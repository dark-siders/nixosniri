{ config, lib, pkgs, ... }:

# ── Луч: передача экрана с ПК на ноутбук ────────────────────────────────────
# Самодостаточный модуль: пакеты собираются из исходников upstream (dev-ревизия),
# передатчик luchd работает пользовательской D-Bus службой, приёмник luch-recv
# показывает поток в отдельном окне (звук в luch-recv пока не реализован).
#
# Включение на хостах:
#   my.luch.role = "sender";   # ПК
#   my.luch.role = "receiver"; # ноутбук
#
# Окно приёмника в Niri (правило добавляется в window-rules.kdl отдельно):
#   window-rule {
#       match title="^luch-recv$"
#       open-floating true
#       default-column-width { fixed 420; }
#   }
#
# Работа на ПК:
#   luchctl list
#   luchctl audio off
#   luchctl mirror "<имя ноутбука>" monitor   # также fast / fast169 / virtual
#   luchctl stats
#   luchctl stop
#
# Avahi уже включён в modules/hardware/printers.nix на обоих хостах,
# поэтому здесь его не дублируем.
# ────────────────────────────────────────────────────────────────────────────

let
  cfg = config.my.luch;
  # Полный PATH службы: стандартные пакеты systemd + наши бинарники.
  luchdPath = config.systemd.user.services.luchd.path;

  version = "0.4.0";
  src = pkgs.fetchFromGitHub {
    owner = "Toxblh";
    repo = "luch-linux";
    # Dev-ревизия с исправленным конвейером захвата на AMD: в v0.4.0
    # vapostproc не линкуется с DMABuf-потоком из pipewiresrc.
    # Внимание: здесь уже есть now_playing, которого нет в Android v0.4.
    rev = "a0d423c409e886f909cbdddd3c9ecde7c83be0a1";
    hash = "sha256-53ttoZ18NadBmAV+Gfoe8avdzQ2l+VnegqrQhlXJia4=";
  };
  cargoVendorHash = "sha256-rmoS9mJW0wByR1kSlZYS29mddScrWvfQI54xN4WrYa8=";

  # Каждый бинарник собирается отдельно из одного workspace.
  mkLuch = name: extra: pkgs.rustPlatform.buildRustPackage ({
    inherit src version;
    pname = name;
    cargoHash = cargoVendorHash;
    # kstring 2.0.5 из Cargo.lock требует rustc 1.96, в stable 26.05 — 1.95.
    cargoBuildFlags = [ "-p" name "--ignore-rust-version" ];
    doCheck = false;
    nativeBuildInputs = [ pkgs.pkg-config ];
    installPhase = ''
      runHook preInstall
      # cargoBuildHook добавляет --target, поэтому бинарник лежит в
      # target/<triple>/release, а не сразу в target/release.
      bin=$(find target -type f -name ${name} -perm -0100 | head -n1)
      test -n "$bin"
      install -Dm755 "$bin" -t $out/bin
      runHook postInstall
    '';
  } // extra);

  luchd = mkLuch "luchd" {
    buildInputs = with pkgs; [
      ffmpeg
      libva
      libdrm
      libglvnd.dev
      glib.dev
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
    ];
    meta.description = "Luch sender daemon (screen mirroring over VA-API)";
  };

  luchctl = mkLuch "luchctl" {
    meta.description = "Command-line client for the Luch sender";
  };

  luch-kms = mkLuch "luch-kms" {
    buildInputs = with pkgs; [ ffmpeg libva libdrm libglvnd.dev ];
    meta.description = "Privileged KMS scanout grabber for Luch's fast mode";
  };

  luch-recv = mkLuch "luch-recv" {
    buildInputs = with pkgs; [
      glib.dev
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
    ];
    meta.description = "Luch receiver for Linux (shows the sender's screen in a window)";
  };

  # pipewiresrc живёт в пакете pipewire, waylandsink — в gst-plugins-bad,
  # vapostproc/h264_vaapi — в gst-vaapi. gst-libav — запасной декодер.
  gstPluginPath = lib.makeSearchPathOutput "out" "lib/gstreamer-1.0" (with pkgs; [
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-vaapi
    gst_all_1.gst-libav
    pipewire
  ]);
in
{
  options.my.luch = {
    role = lib.mkOption {
      type = lib.types.enum [ "off" "sender" "receiver" ];
      default = "off";
      description = "Роль хоста в схеме Луч: передатчик, приёмник или выключено.";
    };

    kmsCapability = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Ставить обёртку luch-kms с CAP_SYS_ADMIN для режима fast.";
    };

    packages = lib.mkOption {
      type = lib.types.attrsOf lib.types.package;
      default = { };
      description = "Собранные пакеты Луча (для отладки и ссылок из других модулей).";
    };
  };

  config = lib.mkMerge [
    {
      my.luch.packages = {
        inherit luchd luchctl luch-kms luch-recv;
      };
    }

    (lib.mkIf (cfg.role == "sender") {
      environment.systemPackages = [ luchd luchctl ];

      systemd.user.services.luchd = {
        description = "Luch sender daemon";
        serviceConfig = {
          Type = "dbus";
          BusName = "dev.luch.Luch1";
          ExecStart = "${luchd}/bin/luchd";
          Restart = "on-failure";
          RestartSec = 3;
        };
        wantedBy = [ "graphical-session.target" ];
        path = [ luchd luchctl ];
        environment = {
          # systemd-lib добавляет к каждому элементу path "/bin", поэтому
          # каталог обёрток (там лежит luch-kms) задаём явно.
          PATH = lib.mkForce "${config.security.wrapperDir}:${lib.makeBinPath luchdPath}:${lib.makeSearchPathOutput "bin" "sbin" luchdPath}";
          GST_PLUGIN_PATH = gstPluginPath;
        };
      };
    })

    # setcap на /nix/store переживёт пересборку плохо: NixOS делает обёртку
    # в /run/wrappers/bin, а luchd находит luch-kms через PATH.
    (lib.mkIf (cfg.role == "sender" && cfg.kmsCapability) {
      security.wrappers.luch-kms = {
        owner = "root";
        group = "root";
        capabilities = "cap_sys_admin=ep";
        source = "${luch-kms}/bin/luch-kms";
      };
    })

    (lib.mkIf (cfg.role == "receiver") {
      environment.systemPackages = [ luch-recv ];

      systemd.user.services.luch-recv = {
        description = "Luch desktop receiver";
        serviceConfig = {
          ExecStart = "${luch-recv}/bin/luch-recv";
          Restart = "on-failure";
          RestartSec = 3;
        };
        wantedBy = [ "graphical-session.target" ];
        environment.GST_PLUGIN_PATH = gstPluginPath;
      };

      # luchd подключается к TCP 47800, видео и звук идут на 47802/47803.
      networking.firewall.allowedTCPPorts = [ 47800 ];
      networking.firewall.allowedUDPPorts = [ 47802 47803 ];
    })
  ];
}

{ pkgs, ... }:

let
  # Загружаем исходники с GitHub
  dbibackend-src = pkgs.fetchFromGitHub {
    owner = "lunixoid";
    repo = "dbibackend";
    rev = "master"; 
    # Используем fakeSha256, чтобы Nix сам определил правильный хеш при первой сборке
    # sha256 = pkgs.lib.fakeSha256; 
    sha256 = "sha256-/cru5KYEHhcSZ5qBQRQHqEJTHbsQeuqRrPxNybMeuIg="; 
  };

  # Создаем окружение Python и добавляем pyusb
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    pyusb
  ]);

  # Определяем сам пакет
  dbibackend-pkg = pkgs.stdenv.mkDerivation {
    pname = "dbibackend";
    version = "latest";
    src = dbibackend-src;

    # Нам не нужна компиляция, только установка обертки
    phases = [ "installPhase" ];

    installPhase = ''
      mkdir -p $out/bin
      
      # Создаем bash-скрипт, который будет точкой входа.
      # Он вызывает интерпретатор с установленным pyusb
      cat <<EOF > $out/bin/dbibackend
      #!/bin/sh
      exec ${pythonEnv}/bin/python ${dbibackend-src}/dbibackend/dbibackend.py "\$@"
      EOF
      
      chmod +x $out/bin/dbibackend
    '';
  };
in
{
  # Добавляем необходимые пакеты в систему
  environment.systemPackages = with pkgs; [
    libusb1
    dbibackend-pkg
  ];

  # Добавляем udev-правило для доступа к Nintendo Switch без sudo
  services.udev.extraRules = ''
    # Nintendo Switch в режиме DBI backend
    SUBSYSTEM=="usb", ATTR{idVendor}=="057e", ATTR{idProduct}=="3000", MODE="0666", GROUP="users"
  '';
}

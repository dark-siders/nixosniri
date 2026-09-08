# Структура репозитория nixosniri

## Хосты

Хосты определяются **автоматически**: любая папка в `hosts/`, в которой есть `meta.nix`, становится конфигурацией flake.

| Flake attr     | Каталог              | GPU (meta)       | Назначение                     |
|----------------|----------------------|------------------|--------------------------------|
| `templates`    | `hosts/templates/`   | intel,amd,nvidia | Шаблон (Выбор GPU  в meta.nix) |

Имя атрибута flake = **имя папки**.  
Системный hostname берётся из `meta.hostName`.

### `meta.nix`

В каждом хосте лежит `hosts/<name>/meta.nix`:

```nix
{
  hostName = "darkside-nb";       # networking.hostName
  userName = "darkside";          # пользователь Home-Manager
  gpuType = "intel";              # intel | amd | nvidia | vm
  role = "desktop";               # desktop | server | vm
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = true;              # false — чужой hardware / своя разметка
  system = "x86_64-linux";
  gitName = "Dark_Siders";        # Git user.name (заглушка в шаблоне)
  gitEmail = "dark_siders@noreply.gitlab.com"; # Git user.email
  portprotonEnable = false;       # включить PortProtonQt (по умолчанию выключен)
}

`flake.nix` читает этот файл и больше не требует ручного добавления хоста.

## Содержимое хоста

hosts/<name>/
├── meta.nix
├── hardware-configuration.nix
├── default.nix              # imports host-specific модулей
└── modules/                 # disk, gaming, pc_soft и т.п.

### Общее :
    - configuration.nix → modules/
    - Home-Manager: home.nix → modules/home-manager/

## GPU / драйверы
- Драйверы выбираются по gpuType из meta.nix:

```
modules/gpu_drivers/        
├── default.nix               # imports ./${gpuType}.nix
├── intel.nix
├── amd.nix
├── nvidia.nix           < **Эксперементально, не тестировалось**
└── vm.nix
```
-  Менять GPU = править одну строку в `meta.nix`, без правок flake.




## Диски
- hosts/*/modules/disk_*.nix обёрнуты в:
```nix
options.my.disk.enable = lib.mkEnableOption "...";
config = lib.mkIf config.my.disk.enable { ... };
```
- Включается/выключается через diskEnable в meta.nix (не в flake).

## DOTFILES
- `modules/home-manager/dotfiles.nix` создаёт out-of-store symlink’и:
`~/.config/<app>  →  ~/nixosniri/<app>/.config/<app>`

`modules/home-manager/dotfiles.nix` создаёт out-of-store symlink’и:

`~/.config/<app> → <repoPath>/<app>/.config/<app>`

По умолчанию `repoPath = ~/nixosniri`.

Если ты клонировал репозиторий в другое место — просто укажи свой путь в `home.nix`:

```nix
{
  my.dotfiles.enable = true;
  my.dotfiles.repoPath = "/home/твой_юзер/путь/до/nixosniri";
}
```

## PortProtonQt

Портированный автором на Nix GUI **PortProtonQt** (PySide6) для PortProton/Steam/GOG.
Подключён как отдельный flake-вход и во включённом состоянии попадает в `environment.systemPackages`.

- **Пакет:** отдельный репозиторий [portprotonqt-nix](https://gitlab.com/dark_siders/portprotonqt-nix) (`gitlab:dark_siders/portprotonqt-nix`).
- **Вход:** `portproton` в `flake.nix`, `nixpkgs.follows = "nixpkgs"`.
- **Модуль:** `modules/others/portproton.nix` (импортируется из `modules/others/default.nix`):

```nix
{ lib, inputs, portprotonEnable, ... }:
{
  environment.systemPackages =
    lib.mkIf portprotonEnable [
      inputs.portproton.packages.x86_64-linux.portprotonqt
    ];
}
```

- **Включение на хосте:** `portprotonEnable = true;` в `hosts/<name>/meta.nix` (по умолчанию `false`), правки flake не нужны.
- **Статус:** включён на `darkside_pc`, выключен на `darkside_nb` и в шаблоне `templates`.
- **Локальный тест правок пакета (до пуша):**

```bash
sudo nixos-rebuild switch --flake .#<host> \
  --override-input portproton ~/portprotonqt-nix
```

## Модули system

| Каталог               | Примеры                              |
|-----------------------|--------------------------------------|
| `modules/core`        | packages, fonts, user, locale        |
| `modules/desktop`     | niri, stylix, portals                |
| `modules/hardware`    | sound, bluetooth, printers           |
| `modules/services`    | flatpak, virt, network helpers       |
| `modules/others`      | portproton, winbox, xbox и т.п.      |
| `modules/gpu_drivers` | intel / amd / nvidia / vm по gpuType |


## Добавление нового хоста :
1. Используй подготовленный шаблон `hosts/templates` или скопируй директорию шаблона и сделай своё имя шаблона
2. Скопируй hardware: `sudo cp /etc/nixos/hardware-configuration.nix hosts/templates/`
3. Измени шаблонный`hosts/templates/meta.nix` по своим предпочтениям  (hostname/username/timezone/locale):

```nix
{
  hostName = "newhost";
  userName = "darkside";
  gpuType = "amd";           # intel | amd | nvidia | vm
  role = "desktop";
  timeZone = "Europe/Moscow";
  defaultLocale = "ru_RU.UTF-8";
  diskEnable = false;        # обычно false на чужом железе
  system = "x86_64-linux";
  gitName = "user";          # Git user.name (заглушка)
  gitEmail = "user@test.com"; # Git user.email (заглушка)
  portprotonEnable = false; # включить PortProtonQt (по умолчанию выключен)
}
```
4. Подключи свои диски по образцу `hosts/templates/default.nix` при необходимости
```nix
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    # ./modules/disks.nix   # если нужны свои диски
  ];
}
```
5. Проверь и собери:
```nix
nix flake show                    # должен появиться templates
sudo nixos-rebuild switch --flake .#templates
```
- flake.nix править не нужно — хост подхватится автоматически.


# Траблшутинг и решение проблем :

## Первая сборка системы происходит очень долго
- Причина: При первом запуске модуль Stylix генерирует и компилирует темы оформления для всех приложений с нуля, что создает высокую нагрузку на CPU и память.
- Решение: Просто подождите, последующие сборки будут происходить быстрее. Сборка занимает от 20 до 60 минут, в зависимости от мощности вашего железа.

## Сборка падает без явных ошибок или по Out-of-Memory (OOM)
- Причина: На слабых конфигурациях сборка может завершаться аварийно из-за нехватки оперативной памяти при параллельной сборке нескольких компонентов.
- Решение: Запустите сборку с ограничением количества параллельных задач и ядер:

```
git add . && sudo nixos-rebuild switch --flake .#darkside_pc --max-jobs 1 --cores 3
```

- Подставь свой хост: `darkside_nb` / `darkside_pc` / другой

## Ошибка при сборке `error (ignored): executing SQLite statement... file is not a database`
- Причина: База данных SQLite, куда Nix кеширует результаты вычислений флейков под root, была некорректно завершена (например, из-за жесткой перезагрузки компьютера/виртуалки или отключения питания). Файл базы битый, поэтому Nix пишет (ignored) — он просто игнорирует кэш и каждый раз вычисляет всё заново с нуля.
- Решение: Поврежденный файл кэша нужно просто удалить: `sudo rm -rf /root/.cache/nix && rm -rf ~/.cache/nix`, а затем запустить сборку снова.
  - Если запускаете сборку через nix-shell, добавить к удалению `sudo rm -f /tmp/nix-eval-cache*`, а затем повторить сборку системы.

## Не запускается графическая оболочка на виртуальной машине Qemu/KVM, висит на tty
- Причина: нет 3D/OpenGL или неверный видеоадаптер.
- Решение:
  - Display: Spice, Listen Type = none
  - OpenGL = on (Auto)
  - Video model = Virtio, 3D acceleration = on
  - В `meta.nix` хоста поставь `gpuType = "vm";`

## Смена местоположения репозитория на компьютере, если не в домашней папке

> [!IMPORTANT]
> По умолчанию, конфигурационные файлы нацелены на хранения репозитория в домашней директории пользователя. Если репозиторий находится в другом месте — укажи путь в `home.nix`:

```nix
my.dotfiles.repoPath = "/полный/путь/до/репозитория";
```

После этого сделай `nixos-rebuild switch`.

## Хост не появляется в `nix flake show`
- Причина: `meta.nix` в папке хоста отсутствует, или папка в списке игнорируемых (`common`, `generated`).
- Решение: В `hosts/<name>/` должен быть файл `meta.nix`. Имя атрибута flake = имя папки.

## Ошибка применения Home-manager параметров пользователя
- Причина: Конфликт конфигурационных файлов в `~/.config`

> [!INFO]
> При сборке выводится отчет на какие файлы жалоба.
> Зачастую это `~/.config/ghostty` или `~/.config/gtk-3.0` + `~/.config/gtk-4.0`

- Решение: Просто удаляем конфликтующие файлы `rm -rf ~/.config/ghostty;rm -rf ~/.config/gtk-3.0;rm -rf ~/.config/gtk-4.0` и запускаем пересборку системы. При пересборке файлы создадутся снова.

## Нет звука, PipeWire не стартует (`Unit pipewire.service could not be found`)

- Причина: в `~/.config/systemd/user/` остались битые симлинки на старый, уже собранный `nix.gc` путь в `/nix/store` (например, `h6y56...-pipewire-1.6.6`). Пользовательский каталог имеет приоритет над `/etc/systemd/user`, поэтому systemd видит нерабочий юнит и не запускает системный от NixOS.
- Такие ссылки появляются, если вручную выполнить `systemctl --user enable pipewire pipewire-pulse`: они указывают прямо в `/nix/store`, а еженедельный `nix.gc` (модуль `modules/core/autoclean.nix`) со временем удаляет этот путь.
- Симптомы: звука нет, `systemctl --user status pipewire` пишет `Unit pipewire.service could not be found`, `wireplumber` при этом `inactive (dead)`.
- Диагностика:

```
systemctl --user list-unit-files | grep -Ei 'pipewire|wireplumber'   # у pipewire будет статус bad
journalctl --user -b | grep -i 'Failed to open.*pipewire'            # покажет путь ~/.config/systemd/user/...
find ~/.config/systemd/user -xtype l                                  # список битых ссылок
```

- Решение: удалить только битые ссылки (`-xtype l` = симлинк, цель которого не существует; нормальные ссылки home-manager не затрагиваются), перечитать юниты и запустить их:

```
find ~/.config/systemd/user -xtype l -delete
systemctl --user daemon-reload
systemctl --user start pipewire.socket pipewire-pulse.socket
```

- Если звук появился, но тишина — проверить, что динамики не в mute, и выставить громкость:

```
wpctl status
wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.5
```

> [!WARNING]
> Не включайте PipeWire вручную через `systemctl --user enable pipewire pipewire-pulse` — на NixOS это создаёт ссылки в `/nix/store`, которые потом удаляет `nix.gc`. Юниты включаются декларативно через `services.pipewire` и попадают в `/etc/systemd/user` при пересборке.

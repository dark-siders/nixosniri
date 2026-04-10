# Добавляем канал (убедитесь, что версия совпадает с вашей NixOS, например 24.11)
sudo nix-channel --add https://github.com/nix-community/home-manager/archive/release-25.05.tar.gz home-manager

# Обновляем каналы
sudo nix-channel --update
![alt_image](screens/pc.png)
<!-- ![alt_image](screens/pc.png) -->


![alt_image](screens/nb.jpg)
<!-- ![alt_image](screens/pc.png) -->

SYSTEM : `NiXOS 25.11`
# Описание Системы
Установлен с графического образа, без какого-либо окружения, дальше устанавливал софт.


# Soft : Смотри конфиг Никса

    



# Настройка Логин Менеджера SDDM, а также Автостарт также прописаны в конфиге Никса
```nix
services.displayManager.sddm = {
  enable = true;
  wayland.enable = true;
};
services.displayManager.defaultSession = "niri";

#Автологин без Юзер манагера
services.displayManager.autoLogin = {
  enable = true;
  user = "PAST YOU USERNAME ";
};

```


# Установка с нуля ( Конфиг оптимизирован для установки на UEFI)
1. Клонирование репозитория 
```
git clone https://gitlab.com/dark_siders/nixosniri && cd nixosniri
```
2. Копирование и сборка конфига NIXOS
```
sudo cp configuration.nix /etc/nixos && sudo cp -r modules/ /etc/nixos && sudo nixos-rebuild switch && stow_configs.sh
```

3. Flakes : 
```
sudo nixos-rebuild switch --flake .#darkside_nb
```


<!--# NOT Actual Parametrs : -->

<!--  -->
<!-- # Настройка OH.MY.ZSH -->
<!--  -->
<!-- ```bash -->
<!-- sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" -->
<!-- ``` -->
<!--  -->
<!-- plugins=( -->
<!-- git -->
<!-- z -->
<!-- docker -->
<!-- fzf -->
<!-- zsh-autosuggestions -->
<!-- history -->
<!-- zsh-syntax-highlighting -->
<!-- ) -->
<!--  -->
<!-- ## zsh-syntax-highlighting && zsh-autosuggestions -->
<!-- ```bash -->
<!-- git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting && git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions -->
<!-- ``` -->
<!--  -->
<!-- ```bash -->
<!-- git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k -->
<!-- echo 'source ~/powerlevel10k/powerlevel10k.zsh-theme' >>~/.zshrc -->
<!-- ``` -->
<!--  -->
<!--  -->
<!-- 3. Установка OhMyZSH -->
<!-- ``` -->
<!-- ./ohmyzsh_install.sh -->
<!-- ``` -->
<!-- 4. Копирование конфигов и установка плагинов и тем для терминала и программ -->
<!-- ``` -->
<!-- ./zsh_config_install.sh -->
<!-- ``` -->






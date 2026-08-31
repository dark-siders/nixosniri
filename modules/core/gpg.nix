{ ... }:

{
  # GPG agent — пароли, ключи, подписи
  programs.gnupg.agent = {
    enable = true;
    # enableSSHSupport = true;  # раскомментируй, если нужен gpg как ssh-agent
  };
}

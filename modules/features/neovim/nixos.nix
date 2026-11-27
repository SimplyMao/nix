{
  modules.nixos.base = {
    # Config lives next to this file and is edited in place
    systemd.user.tmpfiles.rules = [
      "L %h/.config/nvim - - - - %h/nix/modules/features/neovim"
    ];

    persistence.cache.directories = [
      ".local/share/nvim" # plugins installed by vim.pack
      ".local/state/nvim"
    ];
  };
}

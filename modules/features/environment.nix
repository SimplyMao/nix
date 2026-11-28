{lib, ...}: {
  # Your login shell: bash with the CLI tools on its PATH. Tools are added here
  # instead of being installed system-wide.
  wrappers.environment = {
    wlib,
    pkgs,
    config,
    ...
  }: let
    tools = [
      pkgs.mao.neovim
      pkgs.mao.jujutsu
      pkgs.mao.jjui
      pkgs.mao.lf
      pkgs.aria2
      pkgs.nitch
      pkgs.tack
      pkgs.claude-code
    ];
  in {
    imports = [wlib.modules.default];
    package = pkgs.bashInteractive;
    binName = "environment";

    # Load NixOS's environment first (it sets PATH outright), then put the
    # tools in front. Doing it here means /etc/profile skips it later.
    runShell = [
      ''
        if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE-}" ] && [ -e /etc/set-environment ]; then
          . /etc/set-environment
        fi
        export PATH="${lib.makeBinPath tools}:$PATH"
        export EDITOR="${lib.getExe pkgs.mao.neovim}"
        export VISUAL="$EDITOR"
      ''
    ];

    passthru.shellPath = config.wrapperPaths.relPath;
  };
}

{ lib, ... }: {
  wrappers.environment =
    {
      wlib,
      pkgs,
      config,
      ...
    }:
    let
      tools = [
        pkgs.mao.neovimDynamic
        pkgs.claude-code
        pkgs.mao.jujutsu
        pkgs.mao.jjui
        pkgs.aria2
        pkgs.nitch
        pkgs.yazi
        pkgs.tack
      ];
    in
    {
      imports = [ wlib.modules.default ];
      package = pkgs.bashInteractive;
      binName = "environment";

      runShell = [
        ''
          if [ -z "''${__NIXOS_SET_ENVIRONMENT_DONE-}" ] && [ -e /etc/set-environment ]; then
            . /etc/set-environment
          fi
          export PATH="${lib.makeBinPath tools}:$PATH"
          export EDITOR="${lib.getExe pkgs.mao.neovimDynamic}"
          export VISUAL="$EDITOR"
        ''
      ];

      passthru.shellPath = config.wrapperPaths.relPath;
    };
}

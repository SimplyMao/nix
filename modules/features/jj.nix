{lib, ...}: {
  wrappers.jujutsu = {
    wlib,
    pkgs,
    ...
  }: let
    logCommand = ["log" "--reversed" "--no-pager" "-r" "all()" "-n" "20"];
  in {
    imports = [wlib.wrapperModules.jujutsu];

    settings = {
      user = {
        name = "SimplyMao";
        email = "maoirymden@proton.me";
      };

      aliases.l = logCommand;
      ui.default-command = logCommand;
      ui.editor = "nvim";
      ui.merge-editor = "nvimdiff";
      snapshot.max-new-file-size = "50MiB";
      snapshot.auto-update-stale = true;
      revsets = {
        log-graph-prioritize = "present(default@) | present(main)";
      };

      # jj shells out to git for fetch/push
      git.executable-path = "${pkgs.git}/bin/git";

      merge-tools.nvimdiff = {
        program = "nvim";
        merge-args = [
          "-f"
          "-d"
          "$output"
          "-M"
          "$left"
          "$base"
          "$right"
          "-c"
          "wincmd J"
          "-c"
          "set modifiable"
          "-c"
          "set write"
          "-c"
          "/<<<<<</+2"
        ];
        merge-tool-edits-conflict-markers = true;
        edit-args = ["-f" "-d" "$left" "$right"];
      };
    };

    # Ship plain git next to jj, so it's on the login shell's PATH too
    # (nix needs it to fetch git dependencies, e.g. niri's).
    wrapperVariants.git = {
      mirror = false;
      package = pkgs.git;
    };
  };

  wrappers.jjui = {
    wlib,
    pkgs,
    config,
    ...
  }: let
    tomlFormat = pkgs.formats.toml {};
    editor = lib.getExe pkgs.mao.neovim;
    allRevset = "all()";
    mineRevset = "present(@) | ancestors(mine() & mutable(), 2) | present(trunk())";
  in {
    imports = [wlib.modules.default];
    options.settings = lib.mkOption {
      inherit (tomlFormat) type;
    };
    config = {
      package = pkgs.jjui;
      settings = {
        preview.show_at_start = true;
        suggest.exec.mode = "fuzzy";
        actions = [
          {
            name = "edit-file";
            desc = "edit file";
            lua =
              #lua
              ''
                local file = context.file()
                if not file then
                  return
                end
                exec_shell(string.format("%s %q", os.getenv("EDITOR") or "${editor}", file))
              '';
            key = "e";
            scope = "revisions.details";
          }
          {
            name = "toggle-mine";
            desc = "toggle mine/all";
            lua =
              #lua
              ''
                if revset.current() == "${mineRevset}" then
                  revset.set("${allRevset}")
                else
                  revset.set("${mineRevset}")
                end
              '';
            key = "m";
            scope = "revisions";
          }
        ];
      };
      flags = {
        "-r" = allRevset;
      };
      env.JJUI_CONFIG_DIR = let
        generatedFile = tomlFormat.generate "config.toml" config.settings;
        configDir = pkgs.runCommand "jjui-config-dir" {} ''
          mkdir -p $out
          cp ${generatedFile} $out/config.toml
        '';
      in "${configDir}";
    };
  };
}

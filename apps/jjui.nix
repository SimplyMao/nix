{
  lib,
  pkgs,
  wrap,
  apps,
  ...
}:
let
  toml = pkgs.formats.toml { };
  editor = lib.getExe apps.neovim;
  all = "all()";
  mine = "present(@) | ancestors(mine() & mutable(), 2) | present(trunk())";

  settings = {
    preview.show_at_start = true;
    suggest.exec.mode = "fuzzy";
    actions = [
      {
        name = "edit-file";
        desc = "edit file";
        lua = ''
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
        lua = ''
          if revset.current() == "${mine}" then
            revset.set("${all}")
          else
            revset.set("${mine}")
          end
        '';
        key = "m";
        scope = "revisions";
      }
    ];
  };

  configDir = pkgs.runCommand "jjui-config-dir" { } ''
    mkdir -p $out
    cp ${toml.generate "config.toml" settings} $out/config.toml
  '';
in
wrap {
  package = pkgs.jjui;
  flags."-r" = all;
  env.JJUI_CONFIG_DIR = "${configDir}";
}

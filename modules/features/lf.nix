{
  wrappers.lf = {
    wlib,
    pkgs,
    ...
  }: let
    previewer = pkgs.writeShellScriptBin "pv.sh" ''
      file=$1
      w=$2
      h=$3

      if [[ "$( ${pkgs.file}/bin/file -Lb --mime-type "$file")" =~ ^image ]]; then
          ${pkgs.chafa}/bin/chafa -f sixel -s "''${w}x''${h}" --animate off --polite on "$file"
          exit 1
      fi

      ${pkgs.pistol}/bin/pistol "$file"
    '';

    # Highlight folders that survive reboots (impermanence)
    persistColors = pkgs.writeShellScriptBin "persist-colors.sh" ''
      ${pkgs.gawk}/bin/awk '
        $4 ~ /^\/persist\// {
          path = $5
          gsub(/\\040/, " ", path)
          out = out sep path "=01;33"
          sep = ":"
        }
        END { print out }
      ' /proc/self/mountinfo
    '';

    conf =
      pkgs.writeText "config"
      # bash
      ''
        set reverse true
        set preview true
        set sixel true
        set hidden true
        set drawbox true
        set icons true
        set ignorecase true
        set previewer ${previewer}/bin/pv.sh

        map "\""
        map o
        map d
        map e
        map f
        map . set hidden!
        map D delete
        map p paste
        map dd cut
        map y copy
        map ` mark-load
        map <enter> open
        map a rename
        map r reload
        map C clear
        map U unselect

        map g~ cd
        map gh cd
        map g/ /
        map gd cd ~/Downloads
        map gt cd /tmp
        map gv cd ~/Videos
        map go cd ~/Documents
        map gc cd ~/.config
        map gn cd ~/nix
        map gs cd ~/.local/share
        map gm cd /run/media
        map gH cd /persist/userdata

        map ee $ $EDITOR "$f"
        map e. $ $EDITOR .
        map V $ ${pkgs.bat}/bin/bat --paging=always "$f"

        map <C-d> 5j
        map <C-u> 5k

        setlocal ~/Downloads/ sortby time
      '';
  in {
    imports = [wlib.modules.default];
    package = pkgs.lf;
    addFlag = ["-config" (toString conf)];
    runShell = [
      ''export LF_COLORS="$(${persistColors}/bin/persist-colors.sh)''${LF_COLORS:+:$LF_COLORS}"''
    ];
  };
}

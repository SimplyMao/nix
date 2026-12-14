{ root, ... }: {
  formatter = pkgs: pkgs.nixfmt-tree;

  checks =
    pkgs:
    let
      inherit (pkgs) lib;

      ours = lib.fileset.toSource {
        inherit root;
        fileset = lib.fileset.union (root + "/nib.toml") (
          lib.fileset.difference (lib.fileset.fileFilter (file: file.hasExt "nix") root) (root + "/.tack")
        );
      };

      # nib also needs .tack/default.nix, or it flags `import ./.tack` as a
      # missing path. nib.toml skips linting it.
      lintSrc = lib.fileset.toSource {
        inherit root;
        fileset = lib.fileset.union (lib.fileset.fromSource ours) (root + "/.tack/default.nix");
      };
    in
    {
      nix-fmt =
        pkgs.runCommand "nix-fmt-check"
          {
            nativeBuildInputs = [ pkgs.nixfmt ];
          }
          ''
            if ! find ${ours} -name '*.nix' -exec nixfmt --check {} + 2>&1; then
              echo
              echo "Nix files are not nixfmt-clean. Fix with:"
              echo "  nix fmt"
              exit 1
            fi
            touch $out
          '';

      nix-lint =
        pkgs.runCommand "nix-lint-check"
          {
            nativeBuildInputs = [
              pkgs.mao.nib
              pkgs.nix
            ];
          }
          ''
            cd ${lintSrc}
            if ! nib check . 2>&1; then
              echo
              echo "Nix files have nib warnings. Fix with:"
              echo "  nib check --fix ."
              exit 1
            fi
            touch $out
          '';
    };
}

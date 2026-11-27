{
  modules.nixos.base = {
    persistence.data.directories = [
      "nix"
      "Documents"
      "Downloads"

      ".ssh"
    ];
  };
}

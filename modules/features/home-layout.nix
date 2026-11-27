{
  modules.nixos.base = {
    persistence.data.directories = [
      "nix"
      "Documents"
      "Downloads"
      "Pictures"
      "Videos"
      "Music"
      ".ssh"
    ];
    persistence.data.files = [
      ".bash_history"
    ];
  };
}

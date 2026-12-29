{
  lib,
  pkgs,
  inputs,
  ...
}:
let
  # sunbird and sunbird-loader follow the same release tag: update them together
  inherit (inputs) sunbird sunbird-loader;
  release = (lib.importJSON "${sunbird}/web/discord.json").distros.linux-x86_64;

  discord =
    pkgs.runCommand "discord-phoenix-${release.version}" { nativeBuildInputs = [ pkgs.brotli ]; }
      ''
        mkdir $out
        brotli -dc ${
          pkgs.fetchurl { inherit (release) url sha256; }
        } | tar -x --strip-components=1 -C $out files
      '';

  loader = pkgs.runCommand "sunbird-loader" { } ''
    install -D ${sunbird-loader} $out/libphoenix.so
  '';

  item = pkgs.makeDesktopItem {
    name = "sunbird";
    desktopName = "Sunbird";
    exec = "sunbird %U";
    icon = "${sunbird}/crates/ui-desktop/src/tools.sunbird.Sunbird.png";
    startupWMClass = "com.discord.libdiscord";
  };
in
pkgs.buildFHSEnv (
  pkgs.appimageTools.defaultFhsEnvArgs
  // {
    name = "sunbird";
    runScript = "env LD_PRELOAD=${loader}/libphoenix.so SUNBIRD_DISCORD_VERSION=${release.version} ${discord}/bin/discord-phoenix";
    extraInstallCommands = "cp -r ${item}/share $out/share";
  }
)

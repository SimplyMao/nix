{ lib, ... }:
{
  wrappers.voxtype =
    {
      wlib,
      pkgs,
      config,
      ...
    }:
    let
      tomlFormat = pkgs.formats.toml { };
    in
    {
      imports = [ wlib.modules.default ];
      options.settings = lib.mkOption {
        inherit (tomlFormat) type;
      };
      config = {
        package = pkgs.voxtype-vulkan;
        settings = {
          state_file = "auto";
          hotkey.enabled = false;
          whisper = {
            model = "large-v3-turbo";
            # Restrict auto-detection to these, so short phrases aren't misread.
            language = [
              "sv"
              "en"
            ];
            translate = false;
          };
          output = {
            mode = "type";
            fallback_to_clipboard = true;
            notification = {
              on_recording_start = false;
              on_recording_stop = false;
              on_transcription = true;
            };
          };
          osd.enabled = false;
        };
        flags."-c" = tomlFormat.generate "voxtype-config.toml" config.settings;
      };
    };

  modules.nixos.desktop =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.mao.voxtype ];
    };
}

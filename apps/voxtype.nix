{ pkgs, wrap, ... }:
let
  toml = pkgs.formats.toml { };

  settings = {
    state_file = "auto";
    hotkey.enabled = false;
    whisper = {
      model = "large-v3-turbo";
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
in
wrap {
  package = pkgs.voxtype-vulkan;
  flags."-c" = toml.generate "voxtype-config.toml" settings;
}

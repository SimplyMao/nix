{ pkgs, inputs, ... }:
let
  log = [
    "log"
    "--reversed"
    "--no-pager"
    "-r"
    "all()"
    "-n"
    "20"
  ];

  settings = {
    user = {
      name = "SimplyMao";
      email = "maoirymden@proton.me";
    };
    aliases.l = log;
    ui = {
      default-command = log;
      editor = "nvim";
      merge-editor = "nvimdiff";
    };
    snapshot.max-new-file-size = "50MiB";
    snapshot.auto-update-stale = true;
    revsets.log-graph-prioritize = "present(default@) | present(main)";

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
      edit-args = [
        "-f"
        "-d"
        "$left"
        "$right"
      ];
    };
  };
in
inputs.wrapper-modules.wrappers.jujutsu.wrap {
  inherit pkgs settings;
}

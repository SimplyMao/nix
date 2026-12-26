# caps lock = meta/esc; not imported anywhere, add my.keyd to a machine to turn it on
{
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main.capslock = "overload(meta, esc)";
    };
  };
}

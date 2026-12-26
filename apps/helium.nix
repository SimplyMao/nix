{
  pkgs,
  inputs,
  wrap,
  ...
}:
wrap {
  package = (pkgs.extend inputs.helium.overlays.default).helium;
  flagSeparator = "=";
  flags = {
    "--force-dark-mode" = true;
    "--enable-quic" = true;
    "--enable-features" = "WaylandWindowDecorations,HeliumMiddleClickAutoscroll,WebContentsForceDark";
  };
}

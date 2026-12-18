{ inputs, ... }: {
  nixpkgsOverlays = [ inputs.helium.overlays.default ];

  wrappers.helium =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.modules.default ];
      package = pkgs.helium;
      flagSeparator = "=";
      flags = {
        "--force-dark-mode" = true;
        "--enable-quic" = true;
        "--enable-features" = "WaylandWindowDecorations,HeliumMiddleClickAutoscroll,WebContentsForceDark";
      };
    };

  modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.mao.helium ];
  };
}

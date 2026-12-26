{
  outputs =
    _:
    let
      mao = import ./.;
    in
    {
      packages.x86_64-linux = mao.apps;
      nixosConfigurations = mao.machines;
    };
}

{ my, ... }:
{
  imports = [
    my.bash
    my.tools
  ];

  users.users.mao = {
    isNormalUser = true;
    description = "mao's account";
    extraGroups = [ "wheel" ];
    hashedPassword = "$y$j9T$a8S.tTj.DnuLKaTo3nqXh.$QFKbktV6Buut5MNrAJjJ/aIJSw0xWmUjHTs0kimhaHB";
  };
}

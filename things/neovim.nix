{ apps, ... }:
{
  environment.systemPackages = [ apps.neovim ];
  environment.variables.EDITOR = "nvim";
  environment.variables.VISUAL = "nvim";
}

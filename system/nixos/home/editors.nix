{ pkgs, ... }:

{
  home.packages = with pkgs; [
    helix
    neovim
    obsidian
  ];

  # Helix como editor padrao (yazi, git, sudoedit etc.)
  home.sessionVariables = {
    EDITOR = "hx";
    VISUAL = "hx";
  };
}

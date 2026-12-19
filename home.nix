{ pkgs, ... }:
{
  home.stateVersion = "26.11";

  home.packages = [ pkgs.jetbrains-mono ];
  fonts.fontconfig.enable = true;

  programs.ghostty = {
    enable = true;
    settings = {
      font-family = "JetBrains Mono";
      font-size = 12;
      cursor-style = "bar";
      cursor-color = "5ee3a8";
      background = "0b0e11";
      foreground = "e6ebef";
      background-opacity = 0.9;
      window-padding-x = 14;
      window-padding-y = 12;
    };
  };
}

{ pkgs, ... }:

{
  # Install firefox.
  programs.firefox.enable = true;

  # Zoom
  programs.zoom-us.enable = true;

  environment.systemPackages = with pkgs; [
    google-chrome
    keepassxc
    slack
    discord
    zotero
  ];
}

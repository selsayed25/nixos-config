{ pkgs, ... }:
{
  programs.wayfire.enable = true;
  programs.labwc.enable = true;

  environment.systemPackages = with pkgs; [
    foot
    fuzzel
  ];
}

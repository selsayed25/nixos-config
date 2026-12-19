{ pkgs, ... }:
{
  programs.wayfire.enable = true;
  programs.labwc.enable = true;

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  #environment.systemPackages = with pkgs; [

  #];
}

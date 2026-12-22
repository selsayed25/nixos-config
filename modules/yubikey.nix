{ pkgs, ... }:

{
  programs.yubikey-manager.enable = true;

  environment.systemPackages = with pkgs; [
    yubioath-flutter
    pam_u2f
  ];

  security.pam.services.sudo.u2f.enable = true;
  security.pam.u2f.settings.cue = true;
}

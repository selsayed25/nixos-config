{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.callPackage ../pkgs/cardmirror.nix { })
    (pkgs.callPackage ../pkgs/ebb.nix { })
  ];
}

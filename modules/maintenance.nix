{
  # delete generations older than two weeks
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # store identical files only once
  nix.optimise.automatic = true;

  # compressed swap in RAM
  zramSwap.enable = true;
}

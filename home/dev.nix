{
  programs.git = {
    enable = true;
    settings.user = {
      name = "selsayed25";
      email = "elsayedsamise@gmail.com";
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}

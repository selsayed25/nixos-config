{ config, pkgs, ... }:
{
  home.stateVersion = "26.11";

  imports = [ ./dev.nix ];

  home.packages = [ pkgs.jetbrains-mono pkgs.quickshell pkgs.nerd-fonts.jetbrains-mono pkgs.bun pkgs.zed-editor ];
  fonts.fontconfig.enable = true;

#   xdg.configFile."quickshell".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/quickshell";

#   systemd.user.services.quickshell = {
#     Unit = {
#       Description = "Quickshell";
#       PartOf = [ "graphical-session.target" ];
#       After = [ "graphical-session.target" ];
#     };
#
#     Service = {
#       ExecStart = "${pkgs.quickshell}/bin/quickshell";
#       Restart = "on-failure";
#     };
#
#     Install.WantedBy = [ "graphical-session.target" ];
#   };
  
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

  programs.zsh = {
    enable = true;
    initContent = ''
      PROMPT='%B%F{#5ee3a8}%n%f%b %F{#7cc4ff}%~%f '
      echo "$(shuf -n 1 ~/.config/quotes.txt)"
      echo
      fastfetch
    '';
  };

  home.file.".config/quotes.txt".text = ''
    Talk is cheap. Show me the code. --- Linus Torvalds
    Simplicity is prerequisite for reliability. --- Edsger W. Dijkstra
    Premature optimization is the root of all evil. --- Donald Knuth
  '';

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "file";
        source = "${./logo.txt}";
        color = { "1" = "#5ee3a8"; };
      };

      modules = [
        "title" "separator"
        "os" "host" "kernel" "wm" "shell" "cpu" "memory"
        {
          type = "command";
          key = "Boot";
          text = "bootctl status 2>/dev/null | awk -F': ' '/Secure Boot/{print $2; exit}'";
        }
      ];
    };
  };
}

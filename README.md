# nixos-config

My NixOS setup: one laptop, one flake, with Home Manager built in.

- **Desktop**: KDE Plasma 6 on KWin.
- **Boot**: Secure Boot through [Lanzaboote](https://github.com/nix-community/lanzaboote), dual-booted with Windows 11.
- **Terminal:** Ghostty, zsh, fastfetch
- **Release:** NixOS 26.11

## Layout

| Path | What's in it |
|---|---|
| `flake.nix` | Inputs, and the `elsayed-laptop` system |
| `hosts/elsayed-laptop/` | Hostname, user, hardware config |
| `modules/` | System config, one topic per file |
| `home/` | Home Manager: terminal, shell, fonts, user packages |
| `pkgs/` | Packages that aren't in nixpkgs |
| `quickshell/` | A taskbar I'm building in Quickshell (paused) |

## Usage

Apply changes:
 
```sh
sudo nixos-rebuild switch --flake .#elsayed-laptop
```
 
New files need a `git add` first, because flakes ignore untracked files.
 
Update everything from nixpkgs:
 
```sh
nix flake update
sudo nixos-rebuild switch --flake .#elsayed-laptop
```
 
Undo the last switch:
 
```sh
sudo nixos-rebuild switch --rollback
```

## Debate Software

`pkgs/` has Nix packages for two debate programs:
 
- [CardMirror](https://github.com/ant981228/cardmirror), an evidence editor that works with Verbatim files (wraps the AppImage)
- [ebb](https://github.com/shreerammodi/ebb), a flowing app (patches the `.deb`)
 
To use one, copy its file into your own config and add:
 
```nix
environment.systemPackages = [
  (pkgs.callPackage ./cardmirror.nix { })
];
```
 
Both are x86_64 Linux only.
 
To update one, change `version`, set `hash = "";`, and rebuild. The build fails and prints the correct hash to paste in.

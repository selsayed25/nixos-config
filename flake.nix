{
  description = "Sami's NixOS config";

  # inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, lanzaboote, home-manager }: {
    nixosConfigurations.elsayed-laptop = nixpkgs.lib.nixosSystem {
      modules = [
      	./hosts/elsayed-laptop
      	lanzaboote.nixosModules.lanzaboote
      	home-manager.nixosModules.home-manager
      	{
      	  home-manager.useGlobalPkgs = true;
      	  home-manager.useUserPackages = true;
      	  home-manager.users.selsayed = import ./home;
      	}
      ];
    };
  };
}

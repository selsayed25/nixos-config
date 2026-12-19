{
  description = "Sami's NixOS config";
  
  # inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, lanzaboote }: {
    nixosConfigurations.elsayed-laptop = nixpkgs.lib.nixosSystem {
      modules = [ 
	./configuration.nix
	lanzaboote.nixosModules.lanzaboote
      ];
    };
  };
}

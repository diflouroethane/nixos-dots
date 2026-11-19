{
	description = "A NixOS flake";
	inputs = {
 		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
		nixpkgsnew.url = "github:NixOS/nixpkgs?rev=7525d999cd850b9a488817abc89c75dc733acf17";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
		agenix.url = "github:ryantm/agenix";
		agenix.inputs.nixpkgs.follows = "nixpkgs";
		nvf.url = "github:notashelf/nvf";
    	nvf.inputs.nixpkgs.follows = "nixpkgs";

		nix-flatpak.url = "github:gmodena/nix-flatpak?ref=latest";

		blender-bin.url = "https://flakehub.com/f/edolstra/blender-bin/*";
		#noctalia = {
    
    millennium.url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";

		#	url = "github:noctalia-dev/noctalia";
		#	inputs.nixpkgs.follows = "nixpkgs";
		#};
		home-manager = {
			url = "github:nix-community/home-manager/release-26.05";
			inputs.nixpkgs.follows = "nixpkgs";
		};

	};

	outputs = {self, nixpkgs,nixpkgsnew, home-manager, agenix, nvf, nix-flatpak, blender-bin, millennium, unstable, ...}@inputs: {
		
		nixosConfigurations.inspiron = nixpkgs.lib.nixosSystem {
			specialArgs = {inherit inputs;};
			modules = [
				./hosts/inspiron
				
				nix-flatpak.nixosModules.nix-flatpak
				agenix.nixosModules.default	
				home-manager.nixosModules.home-manager
				{
					home-manager.useGlobalPkgs = true;
					home-manager.backupFileExtension = "backup";
					home-manager.useUserPackages = true;
					home-manager.extraSpecialArgs = {inherit inputs;};
					home-manager.users.ethan = import ./hosts/inspiron/home.nix;
					home-manager.sharedModules = [nvf.homeManagerModules.default];
				}
			];
		};

		nixosConfigurations.otabello = nixpkgs.lib.nixosSystem {
		specialArgs = {inherit inputs;};

		modules = [
			./hosts/otabello

			# agenix.nixosModules.default
			home-manager.nixosModules.home-manager
			{
			home-manager = {
				useGlobalPkgs = true;
				backupFileExtension = "backup";
				useUserPackages = true;
				extraSpecialArgs = {inherit inputs;};
				sharedModules = [nvf.homeManagerModules.default];
			};
			}
		];
		};

		nixosConfigurations.tarraco = nixpkgs.lib.nixosSystem {
		specialArgs = {inherit inputs;};

		modules = [
			./hosts/tarraco

			home-manager.nixosModules.home-manager
			{
				home-manager = {
					useGlobalPkgs = true;
					backupFileExtension = "backup";
					useUserPackages = true;
					extraSpecialArgs = {inherit inputs;};
					users.dfe = ./hosts/tarraco/home.nix;
					sharedModules = [nvf.homeManagerModules.default];
				};
			}

		];
		};
		
		nixosConfigurations.iso = nixpkgs.lib.nixosSystem {
		specialArgs = {inherit inputs;};

		modules = [
			"${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
			./hosts/iso
		];
		};
	};
}

{
  description = "beanie's second attempt at NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    opencode.url = "github:GutMutCode/opencode-nix";
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    cardwire = {
        url = "github:opengamingcollective/cardwire";
        inputs.nixpkgs.follows = "nixpkgs";
    };
    forticlient-nixos.url = "github:beeaniebee/forticlient-nixos";
    paperwm = {
      url = "github:paperwm/PaperWM/release";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, zen-browser, lanzaboote, home-manager, opencode, catppuccin, forticlient-nixos, ... } @ inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./nixos/configuration.nix
        catppuccin.nixosModules.catppuccin
        lanzaboote.nixosModules.lanzaboote
        forticlient-nixos.nixosModules.forticlient
        { nixpkgs.overlays = [
          opencode.overlays.default
          (final: prev: {
            gnomeExtensions = prev.gnomeExtensions // {
              paperwm = final.callPackage "${inputs.paperwm}/default.nix" { };
            };
          })
        ]; }

        home-manager.nixosModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "bak";
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.beanie = {
            imports = [
              ./home-manager/home.nix
              catppuccin.homeModules.catppuccin
            ];
          };
        }
      ];
    };
  };
}

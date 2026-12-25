{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let                                                   # NEW block
      mkHome = system: user: home: home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};          # CHANGED: was x86_64-linux
        modules = [
          ./home.nix
          { home.username = user; home.homeDirectory = home; }   # MOVED from home.nix
        ];
      };
    in {
      homeConfigurations.deck = mkHome "x86_64-linux" "deck" "/home/deck";      # CHANGED
      homeConfigurations.armada = mkHome "aarch64-linux" "armada" "/var/home/armada";   # NEW
    };
}

{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      mkHome = system: user: home: hostFile: home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [
          ./home.nix
          hostFile
          { home.username = user; home.homeDirectory = home; }
        ];
      };
    in {
      homeConfigurations.deck = mkHome "x86_64-linux" "deck" "/home/deck" ./deck.nix;
      homeConfigurations.armada = mkHome "aarch64-linux" "armada" "/var/home/armada" ./armada.nix;
    };
}

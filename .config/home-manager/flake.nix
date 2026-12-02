{
  description = "µcodery config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      mkHome = { username, system ? "aarch64-darwin" }:
        home-manager.lib.homeManagerConfiguration {
          extraSpecialArgs = { inherit username; };
          pkgs = nixpkgs.legacyPackages.${system};
          modules = [ ./home.nix ];
        };
    in {
      # `nix run .config/home-manager -- switch ...` runs the pinned home-manager
      packages.aarch64-darwin.default = home-manager.packages.aarch64-darwin.default;
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixpkgs-fmt;
      homeConfigurations = {
        "ucodery" = mkHome { username = "ucodery"; };
        "jpaige" = mkHome { username = "jpaige"; };
      };
    };
}

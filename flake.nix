{
  description = "@jisantuc home manager flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";

    home-manager.url = "github:nix-community/home-manager/release-26.05";

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      flake-utils,
      ...
    }:

    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ self.overlays.${system}.default ];
        };
        mkHome =
          { system }:
          import ./hm-lib.nix {
            inherit pkgs home-manager system;
          };
      in
      {
        overlays.default = final: prev: {
        };
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.bash ];
        };
        homeConfigurations = mkHome {
          inherit system;
        };
      }
    );
}

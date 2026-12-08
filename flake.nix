{
  description = "golang-nix-template";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ] (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        version = pkgs.lib.trim (builtins.readFile ./VERSION);
      in
      {
        # for `nix build` & `nix run`
        packages.default = pkgs.buildGoModule {
          pname = "hello";
          inherit version;

          src = ./.;
          vendorHash = null;

          meta.mainProgram = "hello";
        };

        # for `nix develop`
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [ go ];
        };
      }
    );
}

{
  description = "Dev shell with Hugo Extended";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05"; # choose your channel
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          name = "hugo-dev-shell";

          buildInputs = [
            pkgs.hugo
          ];

          shellHook = ''
            echo "Hugo Extended is available: $(hugo version)"
          '';
        };
      }
    );
}

{
  description = "id_vfim: File integrity monitoring outside the Nix store: a signed baseline of /etc and /boot, rechecked on a schedule, reported as JSON and node_exporter textfile metrics";

  # Consumers set `inputs.nixpkgs.follows`, so this pin only matters for
  # building the repository on its own. The flake takes nothing from devenv:
  # devenv.nix is the development environment, this file is what consumers get.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    systems = ["x86_64-linux" "aarch64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    packages = forAllSystems (pkgs: rec {
      vfim = pkgs.callPackage ./nix/package.nix {};
      default = vfim;
    });

    overlays.default = final: _prev: {
      vfim = final.callPackage ./nix/package.nix {};
    };

    # The package builds with its tests on (nix/package.nix: doCheck).
    checks = forAllSystems (pkgs: {
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
    });

    formatter = forAllSystems (pkgs: pkgs.alejandra);
  };
}

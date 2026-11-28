{
  description = "The development shell of the project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  # The spezi command of the kit. The ref must be the commit in spezi.lock.
  inputs.spezi.url = "github:frederikbeimgraben/spezi/c158ad622c58e8a9386cc2d2e24826295ba4421c";

  outputs =
    { nixpkgs, spezi, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f system nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAll (
        system: pkgs: {
          default = pkgs.mkShell {
            packages = [ spezi.packages.${system}.default ];
          };
        }
      );
    };
}

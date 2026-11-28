{
  description = "The development shell of the project";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  # The spezi command of the kit. The ref must be the commit in spezi.lock.
  inputs.spezi.url = "github:frederikbeimgraben/spezi/73cfee96fc76df00cd602a51aa69acf7cbaae4d2";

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

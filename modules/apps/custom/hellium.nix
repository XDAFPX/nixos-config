{ inputs, ... }: {
  flake.nixosModules.hellium_app = { pkgs, ... }: {
    nixpkgs.overlays = [ inputs.helium.overlays.default ];
    environment.systemPackages = [ pkgs.helium ];
  };
}

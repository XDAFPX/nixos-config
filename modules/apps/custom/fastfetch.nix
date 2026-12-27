{ inputs, ... }: {
  flake.nixosModules.fastfetch_app = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      fastfetch
    ];

    home-manager.sharedModules = [
      { xdg.configFile."fastfetch".source = inputs.fastfetch-config; }
    ];
  };
}

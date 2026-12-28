{ inputs, ... }: {
  flake.nixosModules.kitty_app = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      kitty
    ];

    home-manager.sharedModules = [
      { xdg.configFile."kitty/kitty.conf".source = "${inputs.kitty-config}/kitty.conf"; }
    ];

  };
}

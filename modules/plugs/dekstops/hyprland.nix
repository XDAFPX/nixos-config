{ ... }: {
  flake.nixosModules.hyprland = { pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
    };

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    environment.systemPackages = with pkgs; [
      hypridle
      hyprpicker
      hyprsunset
      wl-clipboard
      cliphist
      grim
      slurp
    ];

    home-manager.sharedModules = [
      ../../../config/hyprland

      {
        services.hyprpolkitagent.enable = true;
      }
    ];
  };
}

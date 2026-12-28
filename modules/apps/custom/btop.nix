{ ... }: {
  flake.nixosModules.btop_app = {
    home-manager.sharedModules = [
      {
        programs.btop = {
          enable = true;
          settings.color_theme = "matugen";
        };
      }
    ];
  };
}

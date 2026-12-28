{ ... }: {
  flake.nixosModules.dm_ly = {
    services.displayManager.ly = {
      enable = true;
      settings = {

        animation = "doom";           

        bigclock = "en";
        clock = "%A %d %B";
        battery_id = "BAT0";
        clear_password = true;
        hide_borders = false;
      };
    };
  };
}

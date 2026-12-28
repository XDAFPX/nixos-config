{ ... }: {
  flake.nixosModules.dm_ly = {
    services.displayManager.ly = {
      enable = true;
      settings = {
        full_color = true;                # hex colours, 0x00RRGGBB

        # pasted from your matugen colours
        bg = "0x001a1110";
        fg = "0x00f1dedc";
        border_fg = "0x00ffb4ab";

        animation = "colormix";           # doom, matrix, colormix, gameoflife
        colormix_col1 = "0x00ffb4ab";
        colormix_col2 = "0x00e7bdb8";
        colormix_col3 = "0x001a1110";

        bigclock = "en";
        clock = "%A %d %B";
        battery_id = "BAT0";
        clear_password = true;
        hide_borders = false;
      };
    };
  };
}

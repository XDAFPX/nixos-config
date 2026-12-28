# LILITH APPS
{ inputs, self,  ... }: {
  flake.nixosModules.pc_apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [

      telegram-desktop
      discord
      obsidian

      mpv
      vlc
      ffmpeg
      imagemagick

    ];

    # --- custom ---

    imports = [
      self.nixosModules.kitty_app
      self.nixosModules.hellium_app
    ];
    

  };
}

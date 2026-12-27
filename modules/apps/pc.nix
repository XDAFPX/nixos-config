# LILITH APPS
{ inputs, self,  ... }: {
  flake.nixosModules.pc_apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [

      telegram-desktop

      mpv
      vlc
      ffmpeg
      imagemagick


      libreoffice
      obsidian
      aseprite
    ];

    # --- custom ---

    imports = [
      self.nixosModules.kitty_app
      self.nixosModules.hellium_app
    ];
    

  };
}

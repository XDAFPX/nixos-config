{ self, ... }: {
  flake.nixosModules.bootloader_limine = {
    boot.loader.limine = {
      enable = true;
      maxGenerations = 10;
      style = {
        wallpapers = [ "${self}/dotfiles/wallpapers/nerv_01.jpg" ];
        wallpaperStyle = "stretched";
        interface.branding = "NERV";
      };
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}

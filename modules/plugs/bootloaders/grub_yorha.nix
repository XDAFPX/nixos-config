{ inputs, ... }: {
  flake.nixosModules.bootloader_yorha = {
    boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      configurationLimit = 10;
	theme = "${inputs.yorha-grub}/yorha-2560x1440";
	gfxmodeEfi = "2560x1440,auto";
    };
    boot.loader.efi.canTouchEfiVariables = true;
  };
}

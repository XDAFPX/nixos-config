{  ... }: {
	flake.nixosModules.bootloader_std = {
# UEFI boot
		boot.loader.systemd-boot.enable = true;
		boot.loader.systemd-boot.configurationLimit = 5;
		boot.loader.efi.canTouchEfiVariables = true;
		boot.loader.timeout = 4;                        
		boot.plymouth.enable = true;                   
	};
	  }

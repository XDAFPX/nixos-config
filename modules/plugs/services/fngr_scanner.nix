{ ... }: {
	flake.nixosModules.fngr_scanner = {

# --- fingerprint scanner ---
		services.fprintd.enable = true;
		services.udev.extraRules = ''
			ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="138a", ATTR{idProduct}=="0017", ATTR{power/control}="on"
			'';

	}




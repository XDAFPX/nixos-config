{ self, inputs, ... }: {
  flake.nixosConfigurations."bobber-mini" = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.bmHardware
      self.nixosModules.bootloader_std
      self.nixosModules.pwr_performance
      self.nixosModules.battery_cap
      self.nixosModules.user_std
      self.nixosModules.server
      {
        networking.hostName = "bobber-mini";
        system.stateVersion = "26.05";       

	services.samba.settings.data = {
	  path = "/data";
	  "guest ok" = "yes";
	  "read only" = "no";
	  "force user" = "gamer";
	};


	networking.networkmanager.ensureProfiles.profiles.lan = {
	  connection = {
	    id = "lan";
	    type = "ethernet";
	    interface-name = "enp0s25";
	    autoconnect-priority = 10;
	  };
	  ipv4 = {
	    method = "manual";
	    address1 = "192.168.1.203/24,192.168.1.1"; # bobber-mini
	    dns = "1.1.1.1;9.9.9.9;";
	  };
	};
      }

    ];
  };
}

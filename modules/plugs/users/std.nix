{  ... }: {
	flake.nixosModules.user_std = {config, ...}: {	users.users."gamer" = {
			isNormalUser = true;
			description = "I'm a great cool";
			extraGroups = [ "networkmanager" "wheel" ];
		};

	home-manager.users.gamer.home.stateVersion = config.system.stateVersion;
	home-manager.users.gamer = { };
	};
	  }

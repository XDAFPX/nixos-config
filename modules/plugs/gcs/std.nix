{  ... }: {
	flake.nixosModules.gc_std = {
		nix.gc = {
			automatic = true;
			dates = "weekly";
			options = "--delete-older-than 14d";
		};
	};
	  }

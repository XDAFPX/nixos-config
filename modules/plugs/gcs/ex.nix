{  ... }: {
	flake.nixosModules.gc_ex = {
		nix.gc = {
			automatic = true;
			dates = "weekly";
			options = "--delete-older-than 4d";
		};
	};
	  }

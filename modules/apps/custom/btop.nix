{ inputs, ... }: {
	flake.nixosModules.btop_app = { pkgs, ... }: {
		{ programs.btop = { enable = true; settings.color_theme = "matugen"; }; }
	};
		 }

{   ... }: {
  flake.nixosModules.performance = { pkgs, ... }: {
	zramSwap = {
	  enable = true;
	  algorithm = "zstd";     
	  memoryPercent = 50;     # max uncompressed size, as % of RAM
	  priority = 100;         # used before disk swap
	};

	boot.kernel.sysctl = {
	  "vm.swappiness" = 150; 
	  "vm.page-cluster" = 0;     
	};
	services.fstrim.enable = true; 
  };
}

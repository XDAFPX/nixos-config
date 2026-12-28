{ self, inputs, ... }: {
  flake.nixosConfigurations.bobber-deluxe = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.hardware       # use the name from your hardware.nix
      self.nixosModules.bootloader_std       
      self.nixosModules.gc_std       
      self.nixosModules.user_std
      self.nixosModules.laptop               
      self.nixosModules.quickshell_desktop  
      self.nixosModules.pwr_performance  
      self.nixosModules.battery_cap  
	

      {
        networking.hostName = "bobber-deluxe";
        system.stateVersion = "26.05";
        services.displayManager.ly.enable = true;   # login screen
      }
    ];
  };
}

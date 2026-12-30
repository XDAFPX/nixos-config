{ self, inputs, ... }: {
  flake.nixosConfigurations.bobber-deluxe = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.locale_std       
      self.nixosModules.hardware       
      self.nixosModules.bootloader_yorha       
      self.nixosModules.gc_std       
      self.nixosModules.user_std
      self.nixosModules.laptop               
      self.nixosModules.quickshell_desktop  
      self.nixosModules.pwr_performance  
      self.nixosModules.battery_cap  
      self.nixosModules.dm_sddm  
      self.nixosModules.gaming  
      self.nixosModules.share_bobber-mini  
	

      {
        networking.hostName = "bobber-deluxe";
        system.stateVersion = "26.05";
      }
    ];
  };
}


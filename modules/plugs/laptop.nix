# EVE
{ inputs, self, ... }: {
  flake.nixosModules.laptop = { pkgs, ... }: {
    imports = [
      # --- CORE ---
      self.nixosModules.pc
    ];

    # --- power and battery ---
    powerManagement.enable = true;
    services.thermald.enable = true;
    powerManagement.powertop.enable = true;

    services.power-profiles-daemon.enable = false;
    
    # --- lid ---
    services.logind.settings.Login = {
      HandleLidSwitch = "suspend";                 
      HandleLidSwitchExternalPower = "ignore";     # for ssh
      HandleLidSwitchDocked = "ignore";
    };

    # --- touchpad ---
    services.libinput.enable = true;     

    # --- firmware updates ---
    services.fwupd.enable = true;



  };
}

# PC
{ inputs, self, ... }: {
  flake.nixosModules.pc = { pkgs, ... }: {
    # --- CORE ---
    imports = [
      self.nixosModules.core
    ];


    # --- printing ---
    services.printing.enable = true;

    # --- bluetooth ---
    services.blueman.enable = true;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings.General = {
        Experimental = true;
      };
    };


    # --- audio ---
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;





  };
}

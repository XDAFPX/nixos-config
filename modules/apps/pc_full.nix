#  APPS FULL
{ inputs, self,  ... }: {
  flake.nixosModules.pc_apps_f = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [


      libreoffice
      aseprite
      audacity

    ];

    # --- custom ---

    imports = [
      self.nixosModules.pc_apps
    ];
    

  };
}

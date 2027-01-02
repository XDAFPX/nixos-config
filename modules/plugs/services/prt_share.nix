{ ... }: {
  flake.nixosModules.prt_server = { pkgs, ... }: {
    services.printing = {
      enable = true;
      listenAddresses = [ "*:631" ];
      allowFrom = [ "@LOCAL" ];
      browsing = true;
      defaultShared = true;
      openFirewall = true;
      drivers = [ 
      pkgs.gutenprint 
      pkgs.hplipWithPlugin
      ];   # depends on your printer
    };

    # services.ipp-usb.enable = true;    # driverless USB printing on newer printers
  };
}

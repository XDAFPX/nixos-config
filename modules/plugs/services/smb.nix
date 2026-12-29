{ ... }: {
  flake.nixosModules.smb = {
    services.samba = {
      enable = true;
      openFirewall = true;
      settings.global = {
        "map to guest" = "Bad User";
        "hosts allow" = "192.168.1. 100.64.0.0/10 127.";   # LAN and Tailscale
        "hosts deny" = "ALL";
      };
    };
    services.samba-wsdd = {
      enable = true;
      openFirewall = true;
    };
  };
}

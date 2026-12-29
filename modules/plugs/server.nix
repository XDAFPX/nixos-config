{ self, ... }: {
  flake.nixosModules.server = { pkgs, ... }: {

    imports = [ 
    self.nixosModules.core
    self.nixosModules.server_apps
    self.nixosModules.performance
    self.nixosModules.smb
    ];

    # users.users.gamer.openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA..." ];
    services.fail2ban.enable = true;

    # --- remote access from anywhere (run: sudo tailscale up) ---
    services.tailscale.enable = true;

    # --- firewall ---
    networking.firewall.enable = true;
    networking.firewall.allowedTCPPorts = [ ];   # e.g. 80 443

    # --- containers ---
    virtualisation.docker = {
      enable = true;
      autoPrune.enable = true;    # weekly cleanup of unused data
    };
    
    users.users.gamer.extraGroups = [ "docker" ];   # root-equivalent

    # --- stay awake ---
    systemd.targets.sleep.enable = false;
    systemd.targets.suspend.enable = false;
    systemd.targets.hibernate.enable = false;
    services.logind.settings.Login.HandleLidSwitch = "ignore";

    # --- housekeeping ---
    services.fstrim.enable = true;
    services.journald.settings.Journal.SystemMaxUse = "250M";

  };
}

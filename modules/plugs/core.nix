# ADAM
{ inputs, self, ... }: {
  flake.nixosModules.core = { pkgs, ... }: {


    #  --- OS ---
    # system.stateVersion = "26.05";  EACH HOST DEFINES IT BY HIMSELF

    # --- nix ---
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;
    nix.settings.extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos.org/"
    ];

    nix.settings.trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];


    # --- network ---
    networking.networkmanager.enable = true;

    # announce your self so that anyone can reach
    services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
        settings.publish = {
          "disable-publishing" = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
        };
      };



    # --- services ---
    services.openssh = {
	enable =true;
	settings.PermitRootLogin = "no";
    };

    # --- apps ---
    imports = [
      self.nixosModules.core_apps
      self.nixosModules.prt_server
    ];
  };
}

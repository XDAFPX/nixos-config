{ self, inputs, ... }: {
  # This is your system configuration entry-point
  flake.nixosConfigurations."bobber-deluxe" = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.nexusModule
      self.nixosModules.myHomeManager

      # inputs.qylock.nixosModules.default ({ pkgs, ... }: {
      #   services.displayManager.sddm.enable = true;
      #   services.displayManager.sddm.wayland.enable = true;
      #
      #   programs.qylock = {
      #     enable = true;
      #     theme = "man-bicycle"; # any directory name under themes/
      #     # sddm.enable = true;     # installs theme + sets it active (default)
      #     # quickshell.enable = true; # adds `qylock-lock` to PATH (default)
      #
      #     # Optional per-theme tweaks (replaces the interactive prompts):
      #     /*
      #     themeOptions = {
      #       terraria.backgroundMode = "time"; # time | random | static
      #       Genshin.backgroundMode = "time";
      #       clockwork.orbital = {
      #         themeMode = "dark";
      #         enableWindup = true;
      #       };
      #       osu.gameMode = "menu"; # menu | game
      #     };
      #     */
      #   };
      # })
    ];
  };

  # This is your configuration.nix, a place where you configure your system
  # You can place it in a separate file.
  flake.nixosModules.nexusModule = { pkgs, config, ... }: {
    imports = [
      # Include the results of the hardware scan.
      inputs.sops-nix.nixosModules.sops
    ];


    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "bobber-deluxe"; # Define your hostname.
    # networking.wireless.enable = true; # Enables wireless support via wpa_supplicant.

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Enable networking
    networking.networkmanager.enable = true;

    # Set your time zone.
    time.timeZone = "Europe/Kyiv";

    # Select internationalisation properties.
    i18n.defaultLocale = "pl_PL.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "uk_UA.UTF-8";
      LC_IDENTIFICATION = "uk_UA.UTF-8";
      LC_MEASUREMENT = "uk_UA.UTF-8";
      LC_MONETARY = "uk_UA.UTF-8";
      LC_NAME = "uk_UA.UTF-8";
      LC_NUMERIC = "uk_UA.UTF-8";
      LC_PAPER = "uk_UA.UTF-8";
      LC_TELEPHONE = "uk_UA.UTF-8";
      LC_TIME = "uk_UA.UTF-8";
    };

    # Enable the X11 windowing system.
    # You can disable this if you're only using the Wayland session.
    # services.xserver.enable = true;
		
    # obs virtual cam (ts got broken after an update)
    # boot.extraModulePackages = with config.boot.kernelPackages; [
    #   v4l2loopback
    # ];
    
    # boot.kernelModules = [
    #   "v4l2loopback"
    # ];

    # boot.extraModprobeConfig = ''
    #   options v4l2loopback exclusive_caps=1 card_label="Virtual Camera"
    # '';

    # Enable KDE Plasma Desktop Environment.
    services.displayManager.ly.enable = true;
    # services.displayManager.sddm.wayland.enable = true;
    services.desktopManager.plasma6.enable = true;
    environment.plasma6.excludePackages = with pkgs.kdePackages; [ 
      discover
      elisa
      spectacle
      kwin
      konsole
      plasma-desktop
      plasma-workspace
    ]; 

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us,us";
    };

    # Enable CUPS to print documents.
    # services.printing.enable = true;
    services.blueman.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      #jack.enable = true;
      #
      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."gamer" = {
      isNormalUser = true;
      description = "I'm a great cool";
      extraGroups = [ "networkmanager" "wheel" "libvirtd" "cdemu" "cdrom" "docker" ];
      packages = with pkgs; [
        # kdePackages.kate
        # thunderbird
      ];
    };

    nixpkgs.overlays = [
      inputs.helium.overlays.default
    ];

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;




    environment.systemPackages = with pkgs; [
      gh
      gcc
      gnumake
      telegram-desktop
      vesktop	
      wineWow64Packages.stable
      steam
      helium
      neovim
      ffmpeg
    ];

    programs.virt-manager.enable = true;
    users.groups.libvirtd.members = ["gamer"];
    virtualisation.libvirtd = {
	enable = true;
	qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
    };
    virtualisation.spiceUSBRedirection.enable = true;
    # virtualisation.waydroid.enable = true;
    # Newer kernel versions may need
    # virtualisation.waydroid.package = pkgs.waydroid-nftables;

    virtualisation.docker.enable = true;
    virtualisation.docker.rootless = {
      enable = true;
      setSocketVariable = true;
    };

    programs.hyprland = {
      enable = true;
      withUWSM = true; # Generates the hyprland-uwsm.desktop entry for display managers
    };

    programs.fish.enable = true;

    # programs.cdemu.enable = true;

    users.extraUsers.gamer = {
      shell = pkgs.fish;
    };

    nix.settings.extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos.org/"
    ];

    nix.settings.trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];


    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    # Enable OpenSSH daemon.
    services.openssh = {
	enable =true;
	settings.PermitRootLogin = "no";
    };

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];

    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # This value determines the NixOS release from which the default settings for stateful data
    # were taken.
    system.stateVersion = "26.05"; # Did you read the comment?


    services.xserver.xkb.options = "ctrl:nocaps";
    console.useXkbConfig = true;
    services.libinput.touchpad.naturalScrolling = true;

    hardware.bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings.General = {
        Experimental = true;
      };
    };

    # laptop
    
    powerManagement.enable = true;
    services.thermald.enable = true;
    powerManagement.powertop.enable = true;

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    home-manager.users.gamer = self.homeModules.gamerModule;
  };
}

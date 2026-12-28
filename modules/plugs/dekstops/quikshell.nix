{ self, inputs, ... }: {
  flake.nixosModules.quickshell_desktop = { pkgs, ... }: {
    imports = [
      self.nixosModules.hyprland
    ];

    services.upower.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      material-symbols
      rubik
      twemoji-color-font
    ];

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

    environment.systemPackages = with pkgs; [
      # the shell itself 
      (import ../../../config/quickshell/build.nix {
        inherit pkgs inputs;
        quickshell = pkgs.quickshell;
      })

      # audio, brightness, notifications
      wireplumber
      lxqt.pavucontrol-qt
      playerctl
      brightnessctl
      ddcutil
      libnotify

      # screenshots, recording, input
      swappy
      tesseract
      wf-recorder
      wtype
      ydotool

      # launcher and menus
      fuzzel
      wlogout

      # things the scripts call
      bc
      jq
      yq-go
      imagemagick
      libqalculate
      translate-shell
      uv
      matugen
      starship
      eza
      fontconfig
      xdg-user-dirs
      xlsclients
      dbus

      # libraries the desktop uses
      glib
      gtk4
      libadwaita
      libsoup_3
      libportal-gtk4
      gobject-introspection
      libdbusmenu-gtk3
      (geoclue2.override { withDemoAgent = true; })

      # theming
      bibata-cursors
      adw-gtk3
      darkly
      kdePackages.breeze
      kdePackages.breeze-icons
      kdePackages.qt6ct

      # panels and file manager
      kdePackages.bluedevil
      kdePackages.plasma-nm
      kdePackages.dolphin
      kdePackages.kdialog
    ];

    #link config

    home-manager.sharedModules = [
      ../../../config/quickshell
      ../../../config/fonts
      ../../../config/fuzzel
      ../../../config/matugen
      ../../../config/wlogout
      ({ lib, config, ... }:
  let
    cfg = "${self}/dotfiles/illogical-impulse/config.json";
    wall = (builtins.fromJSON (builtins.readFile cfg)).background.wallpaperPath;
  in {
    home.activation.seedShell = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ ! -e "$HOME/.config/illogical-impulse/config.json" ]; then
        run install -Dm644 ${cfg} "$HOME/.config/illogical-impulse/config.json"
      fi
      if [ ! -e "${wall}" ]; then
        run install -Dm644 ${self}/dotfiles/wallpapers/shell-wallpaper "${wall}"
      fi
    '';
  })
    ];
  };
}

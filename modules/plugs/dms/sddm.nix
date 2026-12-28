{ self, ... }: {
  flake.nixosModules.dm_sddm = { pkgs, ... }:
    let
      theme = pkgs.sddm-astronaut.override {
        embeddedTheme = "hyprland_kath";
        themeConfig = {
          Background = "${self}/dotfiles/wallpapers/nerv_06.jpg";
        };
      };
    in {
      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        theme = "sddm-astronaut-theme";
        extraPackages = [
          theme
          pkgs.kdePackages.qtmultimedia
          pkgs.kdePackages.qtsvg
          pkgs.kdePackages.qtvirtualkeyboard
        ];
      };
      environment.systemPackages = [ theme ];
    };
}

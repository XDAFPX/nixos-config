# ADAM APPS
{ inputs, self,  ... }: {
  flake.nixosModules.core_apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gh
      git
      gcc
      gnumake
      cmake
      curl
      wget
      ripgrep
      jq
      eza
      rsync
      inetutils
      yazi
      cmatrix
    ];

    # --- custom ---

    imports = [
      self.nixosModules.home
      self.nixosModules.nvim_app
      self.nixosModules.fastfetch_app
      self.nixosModules.fish_app
      self.nixosModules.btop_app
    ];
    

  };
}

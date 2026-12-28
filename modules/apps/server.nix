{ inputs, self,  ... }: {
  flake.nixosModules.server_apps = { pkgs, ... }: {

    environment.systemPackages = with pkgs; [
      docker-compose
      lazydocker
      tmux
      btop
      rsync
      lsof
      ncdu
    ];

  };
}

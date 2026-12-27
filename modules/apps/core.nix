# ADAM APPS
{ inputs,  ... }: {
  flake.nixosModules.core_apps = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      gh
      git
      gcc
      gnumake
      ffmpeg
    ];

  };
}

{ ... }: { #DEAL WITH SOPS AND THAT ALL STUFF LATERRR
  flake.nixosModules.gdrive = {
    programs.fuse.enable = true;

    home-manager.sharedModules = [
      ({ config, lib, ... }:
        let
          home = config.home.homeDirectory;
          drives = [ "gdrive1" "gdrive2" "gdrive3" ];
        in {
          programs.rclone = {
            enable = true;
            remotes = lib.genAttrs drives (name: {
              config = {
                type = "drive";
                scope = "drive";
                client_id = "YOUR_ID.apps.googleusercontent.com";
              };
              secrets = {
                client_secret = "${home}/.config/rclone-secrets/client-secret";
                token = "${home}/.config/rclone-secrets/${name}-token";
              };
              mounts."" = {
                enable = true;
                mountPoint = "${home}/${name}";
                options.vfs-cache-mode = "writes";
              };
            });
          };
        })
    ];
  };
}

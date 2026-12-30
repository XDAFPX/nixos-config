{ inputs, self,  ... }: {

flake.nixosModules."share_bobber-mini" = { pkgs, ... }: {
  environment.systemPackages = [ pkgs.cifs-utils ];

  fileSystems."/mnt/data" = {
    device = "//192.168.1.203/data";
    fsType = "cifs";
    options = [
      "guest"                     # for your passwordless share
      "uid=1000" "gid=100"        # you own the files locally
      "noauto" "x-systemd.automount"
      "x-systemd.idle-timeout=60"
      "x-systemd.mount-timeout=5s"
      "nofail"
    ];
  };
};
}

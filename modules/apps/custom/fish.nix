{ inputs, ... }: {
  flake.nixosModules.fish_app = { pkgs, ... }: {
    programs.fish.enable = true;
    users.defaultUserShell = pkgs.fish;
    programs.fish.interactiveShellInit = ''
      function fish_greeting
        fastfetch
      end
    '';

  };
}

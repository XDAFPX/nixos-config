{ inputs, ... }: {
  flake.nixosModules.fish_app = { pkgs, ... }: {
    programs.fish.enable = true;
    users.defaultUserShell = pkgs.fish;
    programs.fish.interactiveShellInit = ''
      function fish_greeting
        fastfetch
      end
	function yy
	  set tmp (mktemp -t yazi-cwd.XXXXXX)
	  yazi --cwd-file="$tmp"
	  set cwd (cat $tmp)
	  test -n "$cwd"; and cd $cwd
	  rm -f $tmp
	end
    '';

  };
}

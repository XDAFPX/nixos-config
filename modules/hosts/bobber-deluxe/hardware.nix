{self,inputs, ...}:
{flake.nixosModules.hardware = { config, lib, pkgs, modulesPath, ... }:
	{
		imports =
			[ (modulesPath + "/installer/scan/not-detected.nix")
			];

		boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usb_storage" "sd_mod" ];
		boot.initrd.kernelModules = [ ];
		boot.kernelModules = [ "kvm-intel" ];
		boot.extraModulePackages = [ ];

		fileSystems."/" =
		{ device = "/dev/disk/by-uuid/a7f44598-5ef6-417f-b87f-0d1c07d6d8f1";
			fsType = "ext4";
		};

		fileSystems."/boot" =
		{ device = "/dev/disk/by-uuid/9F50-E6B1";
			fsType = "vfat";
			options = [ "fmask=0077" "dmask=0077" ];
		};

		swapDevices =
			[ { device = "/dev/disk/by-uuid/deeedd75-855d-4c8d-b062-22a94ee055f1"; }
			];

			nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
			hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

			hardware.graphics = {
				enable = true;
				extraPackages = with pkgs; [
					intel-media-driver # Broadwell (2014)+ VA-API driver (iHD)
						intel-vaapi-driver # Older i965 fallback; sometimes performs better in browsers
				];
			};
			environment.sessionVariables = {
				LIBVA_DRIVER_NAME = "iHD";
			};
	};}

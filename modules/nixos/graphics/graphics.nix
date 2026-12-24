{pkgs, config, lib, ...}: {
	hardware.graphics = {
		enable = true;
		enable32Bit = true;
		extraPackages = [pkgs.intel-media-driver];
	};

	services.xserver.videoDrivers = ["nvidia"];
	
	hardware.nvidia = {
		modesetting.enable = true;
		open = false;
		powerManagement.enable = true;
		nvidiaSettings = false;
	};

	environment.etc."issue.d/10-spec.issue".text = "Default specialization\n\n";

	boot.postBootCommands = lib.mkIf ((config.environment.sessionVariables.NIXOS_MOBILE_MODE or "0") != "1") ''
		if [ -d /sys/bus/pci/devices/0000:00:02.0 ]; then
			mkdir -p /run/issue.d
			printf '\033[1;31mIntel GPU is present, but you booted into the Default specialization!\033[0m\n\n' > /run/issue.d/20-warn.issue
		fi
	'';

	specialisation."mobile-mode".configuration = {
		environment.etc."issue.d/10-spec.issue".text = lib.mkForce "Mobile-mode specialization\n\n";
		environment.sessionVariables.NIXOS_MOBILE_MODE = "1";
		
		system.nixos.tags = ["mobile-mode"];
		services.xserver.videoDrivers = lib.mkForce ["modesetting"];
		boot.blacklistedKernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "nouveau"];

		services.udev.extraRules = ''
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", ATTR{remove}="1"
		'';
	};

	environment.systemPackages = [(pkgs.writeScriptBin "default-mode" ''
		#!/bin/sh
		if [ "$(id -u)" -ne 0 ]; then
			exec sudo "$0" "$@"
		fi
	
		modprobe think-lmi
		echo "DiscreteGfx" > /sys/class/firmware-attributes/thinklmi/attributes/GraphicsDevice/current_value
		
		echo "Discrete mode active. Rebooting in 3s... (<C-c> to cancel)"
		sleep 3

		TARGET_ENTRY=$(bootctl list | grep -o 'nixos-generation-[0-9]*.conf' | head -n1)
		systemctl reboot --boot-loader-entry="$TARGET_ENTRY"
		'')

		(pkgs.writeScriptBin "mobile-mode" ''
		#!/bin/sh
		if [ "$(id -u)" -ne 0 ]; then
			exec sudo "$0" "$@"
		fi

		modprobe think-lmi
		echo "SwitchableGfx" > /sys/class/firmware-attributes/thinklmi/attributes/GraphicsDevice/current_value
		
		echo "Mobile mode active. Rebooting in 3s... (<C-c> to cancel)"
		sleep 3

		TARGET_ENTRY=$(bootctl list | grep -o 'nixos-generation-.*-mobile-mode.conf' | head -n1)
		systemctl reboot --boot-loader-entry="$TARGET_ENTRY"
		'')
	];
}
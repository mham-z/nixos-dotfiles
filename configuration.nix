{config, lib, pkgs, ...}: {
	nix.settings = {
		experimental-features = [ "nix-command" "flakes" "dynamic-derivations" ];
		auto-optimise-store = true;
	};

	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 30d";
	};

	documentation.enable = false;
	documentation.nixos.enable = false;
	documentation.man.enable = false;

	imports = [./hardware-configuration.nix];

	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.loader.systemd-boot.consoleMode = "1";
	boot.loader.efi.efiSysMountPoint = "/boot";

	boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_12;
	boot.kernel.sysctl."kernel.sysrq" = 502;

	networking.networkmanager.enable = true;
	time.timeZone = "Asia/Karachi";
	hardware.bluetooth.enable = true;
	hardware.bluetooth.powerOnBoot = true;

	boot.extraModprobeConfig = ''
		options thinkpad_acpi fan_control=1 experimental=1
	'';

	services.thinkfan = {
		enable = true;
		sensors = [
			{type = "tpacpi"; query = "/proc/acpi/ibm/thermal";}
		];
		fans = [
			{type = "tpacpi"; query = "/proc/acpi/ibm/fan";}
		];
	
		levels = [
		# [LEVEL  LOW_LIMIT  HIGH_LIMIT]
			[0        0          45]
			[1        40         55]
			[3        50         66]
			[5        60         74]
			[7        68         79]
			[127      74      32767]
		];
	};
	
	systemd.oomd = {
		enable = true;
		enableRootSlice = true;
		enableSystemSlice = true;
		enableUserSlices = true;
	};

	zramSwap = {
		enable = true;
		memoryPercent = 50;
	};

	swapDevices = [{
		device = "/swapfile";
		size = 16 * 1024;
	}];

	hardware.graphics = {
		enable = true;
		enable32Bit = true;
		extraPackages = with pkgs; [
			intel-media-driver
    		intel-vaapi-driver
    		libvdpau-va-gl
		];
	};
	services.xserver.videoDrivers = [ "nvidia" ];
	hardware.nvidia = {
		modesetting.enable = true;
		powerManagement.enable = true;
		powerManagement.finegrained = true;
		open = false;
		nvidiaSettings = true;
		prime = {
			offload = {
				enable = true;
				enableOffloadCmd = true;
			};
			intelBusId = "PCI:0:2:0";
			nvidiaBusId = "PCI:1:0:0";
		};
	};

	environment.sessionVariables = {
		NIXPKGS_ALLOW_UNFREE = "1";

		EDITOR = "nvim";
		VISUAL = "nvim";
		PAGER = "less";
		
		XDG_SESSION_DESKTOP = "sway";
		XDG_CURRENT_DESKTOP = "sway";
		XDG_SESSION_TYPE = "wayland";
		SWAY_UNSUPPORTED_GPU = "1";
		WLR_NO_HARDWARE_CURSORS = "1";

		__GLX_VENDOR_LIBRARY_NAME = "nvidia";
		GBM_BACKEND = "nvidia-drm";
	};

	environment.etc."issue".text = builtins.concatStringsSep "\n" [
		"Welcome to NixOS ${config.system.nixos.version} (\\m) - \\l"
		"Kernel version \\r"
		"Default specialization" "" ""
	];

	specialisation."mobile-mode".configuration = {
		environment.etc."issue".text = lib.mkForce (builtins.concatStringsSep "\n" [
			"Welcome to NixOS ${config.system.nixos.version} (\\m) - \\l"
			"Kernel version \\r"
			"Mobile-mode specialization" "" ""
		]);

		environment.sessionVariables.NIXOS_MOBILE_MODE = "1";
		
		system.nixos.tags = ["mobile-mode"];
		services.xserver.videoDrivers = ["modesetting"];
		hardware.nvidia.nvidiaSettings = lib.mkForce false;
		boot.blacklistedKernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" "nouveau"];

		services.udev.extraRules = ''
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c0330", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x0c8000", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
			ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", ATTR{remove}="1"
		'';

		environment.sessionVariables = {
			__GLX_VENDOR_LIBRARY_NAME = lib.mkForce null;
			GBM_BACKEND = lib.mkForce null;
		};
	};

	users.groups.keyd = {};
	users.users.hamza = {
		isNormalUser = true;
		extraGroups = ["wheel" "video" "input" "keyd" "libvirtd"];
		packages = with pkgs; [
			tree
		];
		shell = pkgs.zsh;
		useDefaultShell = false;
	};

	programs.sway = {
		enable = true;
		wrapperFeatures.gtk = true;
	};

	programs.uwsm = {
		enable = true;

		waylandCompositors.sway = {
			prettyName = "Sway (UWSM)";
			comment = "Sway compositor managed by UWSM";
			binPath = "${pkgs.sway}/bin/sway";
		};
	};
	
	xdg.portal = {
		enable = true;
		wlr.enable = true;
		extraPortals = with pkgs; [
			xdg-desktop-portal-gtk
			kdePackages.xdg-desktop-portal-kde
		];
		
		wlr.settings = {
			screencast = {
				max_fps = 60;
				exec_before = "notify-send -h string:x-canonical-private-synchronous:screencast-alert \"Screencast\" \"Screencast started\"";
				exec_after = "notify-send -h string:x-canonical-private-synchronous:screencast-alert \"Screencast\" \"Screencast ended\"";
				chooser_type = "dmenu";
				chooser_cmd = "${pkgs.tofi}/bin/tofi -c ~/dotfiles/modules/tofi/configs/screencast";
			};
		};

		config = {
			common = {
				"org.freedesktop.impl.portal.FileChooser" = ["kde"];
				"default" = ["gtk"];
			};
			
			sway = {
				"org.freedesktop.impl.portal.FileChooser" = ["kde"];
				"default" = ["gtk"];
			};
		};
	};

	environment.etc."xdg/menus/applications.menu".source = 
		"${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

	services.dbus.enable = true;
	services.seatd.enable = true;
	services.tuned.enable = true;
	services.tuned.ppdSupport = true;
	services.libinput.enable = true;
	services.udisks2.enable = true;
	services.gvfs.enable = true;
	services.gnome.gnome-keyring.enable = true;
	services.flatpak.enable = true;
	programs.dconf.enable = true;

	security.polkit.enable = true;
		services.pipewire = {
		enable = true;
		pulse.enable = true;
	};

	services.keyd = {
		enable = true;
		keyboards = {
			default = {
				ids = ["*"];
				settings.main.capslock = "layer(meta)";
			};
		};
	};
	systemd.services.keyd.serviceConfig.CapabilityBoundingSet = ["CAP_SETGID"];

	hardware.opentabletdriver.enable = true;
	hardware.opentabletdriver.daemon.enable = true;

	environment.systemPackages = with pkgs; [
		wget
		lm_sensors
		pciutils
		keyd
		powertop
		wlock
		tuigreet
		jq
		libqalculate
		htop
		lsof
		aria2
		python3
		lmstudio
		chromium
		ghidra
		uv
		psmisc

		dnsmasq
		desktop-file-utils

		SDL2
		hidapi
		antimicrox

		podman-compose

		(pkgs.writeScriptBin "default-mode" ''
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

	fonts.packages = with pkgs; [
		noto-fonts
		noto-fonts-color-emoji
		nerd-fonts.adwaita-mono
		nerd-fonts.symbols-only
		nerd-fonts.noto
		corefonts
	];
	fonts.fontconfig.enable = true;

	programs.obs-studio = {
		enable = true;
		package = (pkgs.obs-studio.override {
			cudaSupport = true;
		});
	};

	programs.steam = {
		enable = true;
		remotePlay.openFirewall = true;
		dedicatedServer.openFirewall = true;
		localNetworkGameTransfers.openFirewall = true;
		extraCompatPackages = with pkgs; [
			proton-ge-bin
		];
	};
	hardware.steam-hardware.enable = true;

	programs.zsh = {
		enable = true;
		enableCompletion = true; 
		autosuggestions.enable = true;
		syntaxHighlighting.enable = true;

		loginShellInit = ''
		if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = "1" ] && uwsm check may-start; then
			exec uwsm start sway
		fi
		'';

		interactiveShellInit = ''
			source ${pkgs.zsh-vi-mode}/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh
			bindkey "\e[1;5D" backward-word
			bindkey "\e[1;5C" forward-word

			bindkey -M visual "h" visual-backward-char
			bindkey -M visual "j" up-line-or-history
			bindkey -M visual "k" down-line-or-history
			bindkey -M visual "l" visual-forward-char
			
			zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
			autoload -Uz compinit && compinit
			
			nr() {
				if [ -z "$1" ]; then
					echo "Usage: nr <package_name> [arguments]"
					return 1
				fi
				nix run "nixpkgs#$1" -- "''${@[2,-1]}"
			}
		'';

		shellAliases = {
			la = "ls -lAh";
			gclone = "git clone --depth=1";
			root = "sudo -i";
			rs = "sudo nixos-rebuild switch --flake ~/dotfiles/#nixos";
			rb = "sudo nixos-rebuild boot --flake ~/dotfiles/#nixos";
			hs = "home-manager switch --flake ~/dotfiles/#hamza";
			dl = "aria2c -d ~/Downloads/aria2 --split=16";
		};

		setOptions = ["AUTOCD"];
	};

	programs.starship = {
		enable = true;
		settings = {
			add_newline = false;
			character = {
				success_symbol = "[❯](bold green)";
				error_symbol = "[❯](bold red)";
				vimcmd_symbol = "[❮](bold blue)";
			};
		};
	};

	security.wrappers.wlock = {
		enable = true;
		owner = "root";
		group = "root";
		setuid = true;
		setgid = false;
		source = "${pkgs.wlock}/bin/wlock";
	};

	security.sudo.extraConfig = ''
		Defaults passprompt="sudo: authenticating for user %u: "
	'';

	programs.mtr.enable = true;
	programs.gnupg.agent = {
	  enable = true;
	  enableSSHSupport = true;
	};

	virtualisation.libvirtd = {
		enable = true;
		qemu.vhostUserPackages = with pkgs; [virtiofsd];
	};
	programs.virt-manager.enable = true;

	virtualisation.waydroid = {
		enable = true;
		package = pkgs.waydroid-nftables;
	};

	programs.tmux.enable = true;
	programs.screen.enable = true;
	
	programs.kdeconnect.enable = true;

	services.openssh.enable = true;
	services.openssh.openFirewall = true; 

	services.tailscale.enable = true;
	systemd.services.tailscaled.serviceConfig.Environment = [ 
		"TS_DEBUG_FIREWALL_MODE=nftables" 
	];

	networking.nftables.enable = true;
	networking.firewall.allowedTCPPorts = [5900];
	networking.firewall.allowedUDPPorts = [config.services.tailscale.port];
	networking.firewall.trustedInterfaces = [
		"virbr0"
		"podman0"
		config.services.tailscale.interfaceName
	];
	networking.firewall.checkReversePath = "loose";

	systemd.network.wait-online.enable = false; 
	boot.initrd.systemd.network.wait-online.enable = false;

	services.mullvad-vpn.enable = true;
	services.resolved.enable = true;

	programs.nix-ld.enable = true;

	virtualisation.podman = {
		enable = true;
		defaultNetwork.settings.dns_enabled = true;
	};

	system.stateVersion = "26.05"; # DO NOT CHANGE
}
{pkgs, lib, ...}: {
	home.stateVersion = "26.05";

	home.packages = with pkgs; [
		home-manager

		cava
		gh
		cmd-polkit
		udiskie
		wlsunset
		wl-clipboard
		wayvnc
		scrcpy
		ripgrep
		fd
		alarm-clock-applet
		pastel
		nomacs
		dragon-drop
		btop

		kdePackages.dolphin
		kdePackages.dolphin-plugins
		kdePackages.baloo
		kdePackages.kservice
		kdePackages.kde-cli-tools
		kdePackages.kio-extras

		wineWow64Packages.stable
		winetricks

		thunderbird
		bluetui
		aseprite
		krita
		inkscape
		blender
		vlc
		peazip

		prismlauncher
		heroic

		xournalpp
		obsidian
		texstudio
		libreoffice-still
		(texlive.combine {
			inherit (texlive) scheme-medium standalone scontents;
		})

		vscodium
		lua-language-server
		luau-lsp
		rojo
		nil
		clang-tools
		basedpyright
		texlab
	];

	imports = [./modules/home];
	
	home.activation.regenerateSycoca = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
		run ${pkgs.kdePackages.kservice}/bin/kbuildsycoca6 --noincremental
	'';

	services.flameshot = {
		enable = true;
		settings = {
			General = {
				savePath = "/home/hamza/Pictures/Flameshot";
				disabledTrayIcon = false;
				showStartupLaunchMessage = false;
				saveAsFileExtension = ".png";
				showDesktopNotification = true;
				useGrimAdapter = true;
				disabledGrimWarning = true;
			};
		};
	};

	services.cliphist.enable = true;

	services.udiskie = {
		enable = true;
		automount = true;
		tray = "always";
	};

	programs.git = {
		enable = true;
		settings.user = {
			name = "Hamza";
			email = "82454201+mham-z@users.noreply.github.com";
		};
		settings.credential.helper = "${pkgs.gh}/bin/gh auth git-credential";
	};

	programs.nix-your-shell = {
		enable = true;
		enableZshIntegration = true;
		nix-output-monitor.enable = true;
	};


	
	xdg.enable = true;


	xdg.userDirs = {
		enable = true;
		createDirectories = true;
	};

	home.sessionVariables = {
		GDK_CORE_DEVICE_EVENTS = "1";
		GTK_USE_PORTAL = "1";
	};
}

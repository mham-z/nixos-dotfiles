{pkgs, ...}: {
	home.packages = with pkgs; [
		scrcpy
		ripgrep
		fd
		pastel
		nomacs
		dragon-drop
		btop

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
}
{pkgs, lib, ...}: {
	home.packages = with pkgs; [
		cmd-polkit
		wlsunset
		wl-clipboard
		wayvnc
	];

	wayland.windowManager.sway = {
		enable = true;
		package = pkgs.sway;
		config = null;
	};

	xdg.configFile = {
		"sway/config".source = lib.mkForce ./config;
		"sway/configs" = {
			source = ./configs;
			recursive = true;
		};
	};

	home.sessionVariables = {
		SWAY_UNSUPPORTED_GPU = "1";
		WLR_NO_HARDWARE_CURSORS = "1";
		XDG_SESSION_DESKTOP = "sway";
		XDG_CURRENT_DESKTOP = "sway";
		XDG_SESSION_TYPE = "wayland";
		XDG_MENU_PREFIX = "plasma-";
		QT_QPA_PLATFORM = "wayland;xcb";
	};
}

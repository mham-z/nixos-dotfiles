{pkgs, ...}: {
	home.stateVersion = "26.05";

	imports = [./modules/home];

	home.packages = [pkgs.home-manager];

	xdg = {
		enable = true;
		userDirs = {
			enable = true;
			createDirectories = true;
		};
	};

	home.sessionVariables = {
		GDK_CORE_DEVICE_EVENTS = "1";
		GTK_USE_PORTAL = "1";
	};
}

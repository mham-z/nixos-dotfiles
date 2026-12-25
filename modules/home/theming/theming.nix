{pkgs, ...}: {
	home.sessionVariables = {
		QT_QPA_PLATFORMTHEME = "kvantum";
		QT_STYLE_OVERRIDE = "kvantum";
	};

	home.packages = with pkgs; [
		kdePackages.breeze
		kdePackages.breeze-icons
		kdePackages.qqc2-desktop-style
		kdePackages.qtstyleplugin-kvantum
		libsForQt5.qtstyleplugin-kvantum
	];

	qt = {
		enable = true;
		platformTheme.name = "kvantum";
		style.name = "kvantum";
	};

	home.pointerCursor = {
		gtk.enable = true;
		x11.enable = true;
		package = pkgs.adwaita-icon-theme;
		name = "Adwaita";
		size = 24;
	};

	gtk = {
		enable = true;
		gtk3.extraConfig = {
			gtk-application-prefer-dark-theme = 1;
		};
	};

	dconf.settings = {
		"org/gnome/desktop/interface" = {
			color-scheme = "prefer-dark";
		};
	};
}
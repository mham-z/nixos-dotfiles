{pkgs, ...}: {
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
				chooser_cmd = "${pkgs.tofi}/bin/tofi -c ~/.config/tofi/configs/screencast";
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
}
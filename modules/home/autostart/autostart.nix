{lib, ...}:
	let mkAutostart = mobile: desc: cmd: {
		Unit = {
			Description = desc;
			PartOf = ["graphical-session.target"];
			After = ["graphical-session.target"];
			ConditionEnvironment = lib.mkIf (!mobile) "!NIXOS_MOBILE_MODE=1";
		};
		Service = {
			ExecStart = "/usr/bin/env ${cmd}";
			Slice = "app-graphical.slice";
			Restart = "on-failure";
			RestartSec = "2s";
			TimeoutStopSec = "5s";
		};
		Install.WantedBy = ["graphical-session.target"];
	};
in {
	systemd.user.startServices = "suggest";
	systemd.user.services = {
		wlsunset    = mkAutostart true  "wlsunset"              "wlsunset -l 25 -L 67";
		footserver  = mkAutostart true  "Foot Server"           "foot --server";

		zen         = mkAutostart false "Zen Browser"           "flatpak run app.zen_browser.zen";
		vesktop     = mkAutostart false "Equibop"               "equibop";
		zapzap      = mkAutostart false "ZapZap"                "flatpak run com.rtosta.zapzap";
		thunderbird = mkAutostart false "Thunderbird"           "thunderbird";
		alarm-clock = mkAutostart false "alarm-clock"           "sh -c 'sleep 10 && exec alarm-clock-applet --hidden'";
		budslink    = mkAutostart false "BudsLink"              "flatpak run io.github.maniacx.BudsLink --gapplication-service";
		kdeconnectd = mkAutostart false "KDE Connect Daemon"    "kdeconnectd";
		kdeconnecti = mkAutostart false "KDE Connect Indicator" "kdeconnect-indicator";
		#antimicrox = mkAutostart false "AntiMicroX"            "antimicrox --tray";
		steam       = mkAutostart false "Steam"                 "steam -silent";
	};

	xdg.configFile."autostart/alarm-clock-applet.desktop".text = ''
		[Desktop Entry]
		Type=Application
		Name=Alarm Clock
		Exec=alarm-clock-applet --hidden
		Hidden=true
	''; # why are you like this
}

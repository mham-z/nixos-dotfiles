{inputs, ...}: {
	imports = [
		inputs.nix-flatpak.nixosModules.nix-flatpak
	];

	services.flatpak = {
		enable = true;

		update.auto = {
			enable = true;
			onCalendar = "weekly";
		};

		packages = [
			"app.zen_browser.zen"
			"com.dec05eba.gpu_screen_recorder"
			"com.github.Matoking.protontricks"
			"com.github.flxzt.rnote"
			"com.rtosta.zapzap"
			"com.stremio.Stremio"
			"io.github.maniacx.BudsLink"
			"net.sapples.LiveCaptions"
			"org.gnome.Calculator"
			"org.remmina.Remmina"
			"org.signal.Signal"
			"org.vinegarhq.Sober"
			"org.vinegarhq.Vinegar"
		];

		overrides = {
			global = {
				Context.filesystems = ["xdg-config/autostart"];
			};

			"app.zen_browser.zen" = {
				Context = {
					filesystems = [
						"home"
						"xdg-run/app/org.keepassxc.KeePassXC:ro"
					];
					persistent = [".mozilla"];
					devices = ["dri"];
				};
			};

			"com.dec05eba.gpu_screen_recorder" = {
				Environment = {
					GTK_THEME = "Adwaita:dark";
				};
			};

			"com.rtosta.zapzap" = {
				Context.filesystems = ["home"];
			};

			"org.vinegarhq.Sober" = {
				Context = {
					filesystems = [
						"xdg-run/app/com.discordapp.Discord:create"
						"xdg-run/discord-ipc-0"
					];
					devices = ["input"];
				};
			};

			"org.vinegarhq.Vinegar" = {
				Context.filesystems = ["~/Projects"];
			};
		};
	};
}

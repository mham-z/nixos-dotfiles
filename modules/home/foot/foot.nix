{...}: {
	home.sessionVariables = {
		TERMINAL = "foot";
	};

	xdg.terminal-exec = {
		enable = true;
		settings = {
			default = ["foot.desktop"];
		};
	};

	programs.foot = {
		enable = true;

		settings = {
			main = {
				font = "NotoSansM Nerd Font:size=12";
				font-size-adjustment = 1;
				pad = "0x0 center-when-maximized-and-fullscreen";
				resize-by-cells = false;
				resize-keep-grid = false;
			};

			bell = {
				system = "yes";
				urgent = "yes";
				notify = "yes";
				visual = "no";
			};

			colors-dark = {
				background = "2E3440";
				foreground = "D8DEE9";

				regular0 = "3B4252";
				regular1 = "BF616A";
				regular2 = "A3BE8C";
				regular3 = "EBCB8B";
				regular4 = "81A1C1";
				regular5 = "B48EAD";
				regular6 = "88C0D0";
				regular7 = "E5E9F0";

				bright0 = "4C566A";
				bright1 = "BF616A";
				bright2 = "A3BE8C";
				bright3 = "EBCB8B";
				bright4 = "81A1C1";
				bright5 = "B48EAD";
				bright6 = "8FBCBB";
				bright7 = "ECEFF4";

				flash = "88C0D0";
				cursor = "2E3440 D8DEE9";
			};
		};
	};
}

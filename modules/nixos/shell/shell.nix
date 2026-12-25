{pkgs, ...}: {
	users.users.hamza = {
		shell = pkgs.zsh;
		useDefaultShell = false;
	};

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
			bindkey -e
			bindkey "\e[1;5D" backward-word
			bindkey "\e[1;5C" forward-word
			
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

	environment.sessionVariables = {
		EDITOR = "nvim";
		VISUAL = "nvim";
		PAGER = "less";
	};
}
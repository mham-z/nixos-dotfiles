{pkgs, ...}:
{
	programs.neovim = {
		enable = true;

		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		plugins = with pkgs.vimPlugins; [
			nord-nvim
			gitsigns-nvim
			telescope-nvim
			nvim-spectre
			blink-cmp
			nvim-treesitter.withAllGrammars
			nvim-treesitter-textobjects
			render-markdown-nvim
		];
	};

	xdg.configFile."nvim".source = ./config;
}

local PLUGINS = {
	"blink";
	"gitsigns";
	"nord";
	"telescope";
	"spectre";
	"treesitter";
	"textobjects";
}

require("options")
require("keymaps")

for _, name in ipairs(PLUGINS) do
	require("plugins."..name)
end
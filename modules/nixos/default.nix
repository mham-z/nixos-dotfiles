let
	mod = name: ./. + "/${name}/${name}.nix";
in
{
	imports = [
		(mod "nix-meta")

		(mod "boot")
		(mod "graphics")
		(mod "memory")
		(mod "networking")
		
		(mod "shell")
		(mod "thinkfan")
		(mod "keyd")
		(mod "virtualization")

		(mod "sway")
		(mod "apps")
		(mod "flatpak")
		(mod "services")
		(mod "fonts")
		(mod "steam")
	];
}
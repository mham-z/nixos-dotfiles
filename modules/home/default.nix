let
  mod = name: ./. + "/${name}/${name}.nix";
in
{
  imports = [
    (mod "sway")
    (mod "waybar")
    (mod "mako")
    (mod "autostart")

    (mod "foot")
    (mod "tofi")
    (mod "fastfetch")
    (mod "neovim")
    (mod "xwl-icewm")

    (mod "nixcord")
  ];
}
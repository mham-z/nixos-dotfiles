let
  mod = name: ./. + "/${name}/${name}.nix";
in
{
  imports = [
    (mod "nix-meta")
    (mod "graphics")
    (mod "networking")
  ];
}
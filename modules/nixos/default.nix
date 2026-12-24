let
  mod = name: ./. + "/${name}/${name}.nix";
in
{
  imports = [
    (mod "nix-meta")
    (mod "graphics")
    (mod "memory")
    (mod "networking")
    (mod "thinkfan")
  ];
}
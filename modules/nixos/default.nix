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
    
    (mod "thinkfan")
    (mod "keyd")
    (mod "virtualization")
  ];
}
{
  mkTarget,
  pkgs,
  lib,
  config,
  ...
}:
let
  name = "neomutt";
in
mkTarget {
  inherit name;
  humanName = name;

  configElements =
    { colors }:
    {
      programs.neomutt.extraConfig =
        let
        in
        ''

        '';
    };
}

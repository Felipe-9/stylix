{ lib, pkgs, ... }:
{
  stylix.testbed.ui.command = {
    text = lib.getExe pkgs.neomutt;
    useTerminal = true;

  };
  home-manager.sharedModules = lib.singleton { programs.neomutt.enable = true; };
}

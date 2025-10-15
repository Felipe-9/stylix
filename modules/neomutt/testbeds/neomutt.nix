{ lib, pkgs, ... }:
{
  stylix.testbed.ui.command = {
    text = lib.getExe pkgs.neomutt;
    useTerminal = true;
  };

  home-manager.sharedModules = lib.singleton {
    programs.neomutt.enable = true;
    accounts.email.accounts.test =
      let
        address = "test@gmail.com";
        realName = "Test";
      in
      {
        primary = true;
        inherit address realName;
        userName = address;
        flavor = "gmail.com";
        passwordCommand = "echo pass";

        msmtp.enable = true;
        notmuch.enable = true;
        neomutt = {
          enable = true;
          mailboxType = "imap";
        };
      };
  };
}

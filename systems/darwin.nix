{ inputs, pkgs, ... }:

{
  system = {
    # Used for backwards compatibility, please read the changelog before changing.
    # $ darwin-rebuild changelog
    stateVersion = 6;
    primaryUser = "kecrily";
    configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

    defaults = {
      dock = {
        autohide = true;
        tilesize = 64;
        show-recents = false;
        show-process-indicators = false;

        mru-spaces = false;
      };
      finder = {
        ShowPathbar = true;
        ShowStatusBar = false;
      };
      screencapture.location = "~/Pictures/Screenshots";

      NSGlobalDomain.AppleShowAllExtensions = true;
      hitoolbox.AppleFnUsageType = "Change Input Source";
    };
  };

  users.knownUsers = [ "kecrily" ];
  users.users.kecrily = {
    home = "/Users/kecrily";
    uid = 501;
    shell = pkgs.fish;
  };

  environment.shells = [ pkgs.fish ];

  programs.fish.enable = true;

  environment = {
    pathsToLink = [ "/share/zsh" ];
    variables = {
      ZDOTDIR = "$HOME/.config/zsh";
    };
  };

  security.pam.services.sudo_local.touchIdAuth = true;
}

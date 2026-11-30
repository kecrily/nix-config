{ pkgs, config, ... }:

let
  copilotHome = "${config.xdg.configHome}/copilot";
in
{
  programs.gh = {
    enable = true;
    extensions = with pkgs; [
      gh-poi
    ];
  };

  programs.github-copilot-cli = {
    enable = true;
  };

  home.packages = with pkgs; [
    github-copilot-app

    act
  ];

  home.sessionVariables = {
    "COPILOT_HOME" = copilotHome;
  };


  # GitHub Copilot App
  launchd.agents.copilot-home-env = {
    enable = true;
    config = {
      ProgramArguments = [
        "/bin/sh"
        "-c"
        "launchctl setenv COPILOT_HOME '${copilotHome}'"
      ];
      RunAtLoad = true;
    };
  };
}

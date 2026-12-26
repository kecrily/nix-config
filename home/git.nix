{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    signing.key = "6492E00686064BD8561BADBDA2547DFF0237D6EC";
    settings = {
      user.name = "Percy Ma";
      user.email = "kecrily@gmail.com";

      core = {
        autocrlf = "input";
        fsmonitor = true;
      };
      init.defaultBranch = "main";
      commit = {
        gpgSign = true;
        verbose = true;
      };
      branch.sort = "-committerdate";
      tag.gpgSign = true;
      fetch = {
        prune = true;
        followRemoteHEAD = "warn";
        writeCommitGraph = true;
      };
      pull.rebase = true;
      push = {
        default = "current";
        gpgSign = "if-asked";
        autoSetupRemote = true;
        followTags = true;
      };
      merge = {
        ff = "only";
        conflictStyle = "zdiff3";
      };
      rebase = {
        autoStash = true;
        autoSquash = true;
        updateRefs = true;
      };
      blame = {
        date = "relative";
        coloring = "highlightRecent";
      };
      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
      };
      status = {
        branch = true;
        short = true;
        showStash = true;
        showUntrackedFiles = "all";
      };
      submodule.recurse = true;
      apply.whitespace = "fix";
      help.autoCorrect = "prompt";
      credential.helper = "osxkeychain";
      alias = {
        get = "!f() { ghq get --look $@; }; f";
      };
      ghq.root = "~/desktop/project";
    };
  };

  # use kitten diff as difftool
  programs.kitty = {
    enableGitIntegration = true;
  };

  programs.jujutsu = {
    enable = true;
  };

  home.packages = with pkgs; [
    ghq
  ];
}

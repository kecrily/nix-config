{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };

    casks = [
      "appcleaner"
      "dingtalk"
      "ipfs"
      "ipfs-desktop"
      "motrix"
      "neteasemusic"
      "netnewswire"
      "pictogram"
      "tencent-meeting"
      "vmware-fusion"
      "xcodes-app"
      "zoom"
      "sable"
      "steam"
    ];
  };
}

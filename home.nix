{ config, pkgs, inputs, ... }:

{
  home.username = "danil";
  home.homeDirectory = "/home/danil";
  home.stateVersion = "26.11";

  programs.ghostty = {
    enable = true;
    settings = {
      # theme = "Arthur";
      theme = "Atom";
      app-notifications = "no-clipboard-copy";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  programs.yazi = {
    enable = true;
    settings.mgr = {
      # [parent current preview]: 0 hides the parent column, preview gets most of the width
      ratio = [ 0 3 7 ];
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "danil";
      email = "danilmalkov@proton.me";
    };
    settings.init = {
      defaultBranch = "main";
    };
  };

   programs.ssh = {
    enable = true;
    matchBlocks."github.com" = {
      user = "git";
      identityFile = "~/.ssh/id_ed25519";
      identitiesOnly = true;
      addKeysToAgent = "yes";
    };
  };
}


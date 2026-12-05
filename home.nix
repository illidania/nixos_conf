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
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "danil";
      email = "danilmalkov@proton.me";
    };
  };
}

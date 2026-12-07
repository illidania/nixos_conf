{ ... } : {
  imports = [ ./hardware-configuration.nix ];
  networking.hostName = "pc";
  system.stateVersion = "26.11";
}

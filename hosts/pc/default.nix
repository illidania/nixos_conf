{ pkgs, ... } : {
  imports = [ ./hardware-configuration.nix ];
  networking.hostName = "pc";
  system.stateVersion = "26.11";

  # External monitor brightness over DDC/CI (HDMI has no kernel backlight).
  hardware.i2c.enable = true;                  # loads i2c-dev, creates the i2c group
  users.users.danil.extraGroups = [ "i2c" ];
  environment.systemPackages = with pkgs; [
    ddcutil
    gnomeExtensions.brightness-control-using-ddcutil
  ];

  # Weekly AITU academic mobility digest: PC only (not on the laptop).
  home-manager.users.danil.imports = [ ../../mobility-digest.nix ];
}

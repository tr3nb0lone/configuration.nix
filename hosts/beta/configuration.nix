{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  services.displayManager.ly.settings.animation = "blackhole";
}

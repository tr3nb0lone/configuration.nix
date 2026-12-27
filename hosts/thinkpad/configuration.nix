{
  imports = [
    ./hardware-configuration.nix
    ../common.nix
  ];

  security.pki.certificateFiles = [ ./mssp-dev-ca.crt ];

  boot.extraModprobeConfig = ''
    options thinkpad_acpi fan_control=1 experimental=1
  '';

  networking.extraHosts = ''
    192.168.1.41 keycloak.betatechhub.com enroll.siem-pilot.betatechhub.com siem-pilot.betatechhub.com siem.beta
  '';

  services.displayManager.ly.settings.animation = "matrix";

  services.thinkfan = {
    enable = true;
    fans = [
      {
        type = "tpacpi";
        query = "/proc/acpi/ibm/fan";
      }
    ];
  };
}

{config, pkgs, lib, ... }:

{

  services.blueman.enable = true;
  services.power-profiles-daemon.enable = true;

 services.displayManager.ly = {
    enable = true;
  };

# Enable CUPS to print documents.
#services.printing.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  services.libinput.enable = true;
  services.gnome.gnome-keyring.enable = true;

  services.openssh = {
    enable = true;
  };

  services.fprintd = {
    enable = true;
    package = pkgs.fprintd-tod;  # Usa la versión con soporte para drivers de terceros
    tod.enable = true;
    tod.driver = pkgs.libfprint-2-tod1-broadcom;
  };

  systemd.services.logid = {
    description = "Logitech Configuration Daemon";
    wantedBy = [ "multi-user.target" ]; # mejor que graphical-session.target para un servicio de sistema
      wants = [ "systemd-udev-settle.service" ];
    after = [ "systemd-udev-settle.service" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.logiops}/bin/logid -c /home/pelli/MyDotfiles/config/logiops/logid.cfg";
      User = "root";
      Restart = "on-failure";
    };
  };
}

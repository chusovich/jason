{ lib, ... }:

{
  virtualisation.oci-containers.containers.beszel-hub = {
    image = "henrygd/beszel:0.21.2";
    environment = {
      APP_URL = "http://192.168.10.131:8090";
      DISABLE_SSH = "true";
      CHECK_UPDATES = "true";
    };
    ports = [ "8090:8090" ];
    volumes = [ "/var/lib/beszel-hub:/beszel_data" ];
  };

  networking.firewall.allowedTCPPorts = [ 8090 ];
}

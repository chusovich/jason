{ ... }:

{
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = 1;
    "net.ipv6.conf.all.forwarding" = 1;
    "net.ipv6.conf.end0.accept_ra" = 2;
    "net.ipv6.conf.end0.accept_ra_rt_info_max_plen" = 64;
  };

  systemd.tmpfiles.rules = [ "d /var/lib/otbr 0755 root root -" ];

  networking.firewall.allowedTCPPorts = [
    8081 # OTBR REST API, used by the Home Assistant OpenThread Border Router integration
  ];
  networking.firewall.allowedUDPPorts = [
    5353 # mDNS, lets Home Assistant and phones discover the border router
    49154 # Thread Border Agent (MeshCoP), used to hand Thread credentials to devices
  ];

  virtualisation.oci-containers.containers.otbr = {
    image = "openthread/border-router:v2026.11.0";
    environment = {
      OT_RCP_DEVICE = "spinel+hdlc+uart:///dev/ttyUSB0?uart-baudrate=460800&uart-init-deassert";
      OT_INFRA_IF = "end0";
      OT_THREAD_IF = "wpan0";
      OT_LOG_LEVEL = "7";
      OT_REST_LISTEN_ADDR = "0.0.0.0";
    };
    devices = [
      "/dev/ttyUSB0:/dev/ttyUSB0"
      "/dev/net/tun:/dev/net/tun"
    ];
    volumes = [ "/var/lib/otbr:/data" ];
    extraOptions = [
      "--network=host"
      "--cap-add=NET_ADMIN"
    ];
  };
}

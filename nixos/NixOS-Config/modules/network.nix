{ ... }: {
  flake.nixosModules.network = {
    networking.networkmanager.enable = true;
    networking.firewall.enable = true;
    # networking.wireless.enable = true;

    # services.twingate.enable = true;

    networking.nameservers = [
      "172.16.1.2"
      "172.16.1.3"
      "8.8.8.8"
    ];

    boot.kernel.sysctl."net.bridge.bridge-nf-call-iptables" = 0;
  };
}

{ self, ... }: {
  imports = with self.nixosModules; [
    android-development
    audio
    bluetooth
    boot
    cad
    claude
    development
    docker
    # drone
    font
    i3
    locale
    # lutris
    mime
    neovim
    network
    nix
    obsidian
    office
    okular
    opencode
    pi-dev
    reticulum
    terminal
    timezone
    udisk2
    user
    virt-manager
    vscode
    wireless
  ];

  networking.hostName = "HP-Laptop";

  # Trust the Fortinet CA certificate
  security.pki.certificateFiles = [
    ./FG101FTK23009213.crt
  ];


  # Bridge for VMs — slaves enp3s0 into br0 so VMs are on the LAN
  networking.bridges.br0.interfaces = [ "enp0s31f6" ];
  networking.interfaces.br0 = {
    useDHCP = true;

    # ipv4.routes = [
    #   {
    #     address = "172.0.0.0";
    #     prefixLength = 8;
    #     via = "10.37.12.102";
    #   }
    # ];
  };

  # Don't let NetworkManager manage the enslaved physical interface and vpn interface
  networking.networkmanager.unmanaged = [
    "enp0s31f6"
    "br0"
    "tun0"
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}

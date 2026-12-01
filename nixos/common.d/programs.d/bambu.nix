{ ... }: {
  # Bambu Studio has no NixOS module/openFirewall option. LAN-only mode
  # discovers printers via Bambu's SSDP variant on UDP 1990/2021, and the
  # NixOS firewall drops those multicast/broadcast packets by default.
  networking.firewall = {
    allowedUDPPorts = [ 1990 2021 ];
    extraCommands = ''
      iptables -A nixos-fw -p udp -m pkttype --pkt-type multicast \
        -m multiport --dports 1990,2021 -j nixos-fw-accept
    '';
  };
}

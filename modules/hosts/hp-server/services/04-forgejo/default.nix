let
  serviceName = "forgejo";
  domain = "${serviceName}.tailb1bb3f.ts.net";
in
{
  den.aspects.hp-server.services.${serviceName}.nixos = {
    imports = [
      ./_compose.nix
    ];

    services.caddy.virtualHosts.${domain}.extraConfig = ''
      bind tailscale/${serviceName}
      tailscale_auth
      reverse_proxy 127.0.0.1:8004
    '';

    networking.firewall.allowedTCPPorts = [ 222 ];
  };
}

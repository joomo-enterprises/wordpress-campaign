# OPNsense / edge appliance checklist — used as scanning infrastructure

The December campaign launched from a FreeBSD OPNsense firewall on a university
network. The reporting does not establish how it was taken over; this checklist is
about removing the conditions that let an appliance serve files and originate scans.

## Management plane

- No web GUI, SSH or API reachable from WAN. Management on a dedicated VLAN or VPN only.
- Remove unused services and users; rotate credentials and API keys.
- Check for unauthorised packages, cron entries, startup scripts and users.

## Egress

- Restrict outbound traffic from the appliance itself to update servers, resolvers and
  logging. A firewall should not be able to scan arbitrary internet hosts.
- Alert on outbound volume or destination fan-out that differs from appliance norms.

## File serving

- The appliance must not serve a web root. If a captive portal or proxy page exists,
  confirm it cannot write or serve arbitrary files from the internet.
- Check for web shells, unexpected paths under the web root, and recently modified
  config files.

## Evidence and rebuild

- Preserve logs and disk before cleaning if the appliance served files.
- Rebuild from a known configuration and firmware rather than removing artefacts in place.
- Review DNS and flow logs for the campaign window from 22 December 2026.

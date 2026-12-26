---
title: "The Appliance Is Not a Scanning Proxy"
slug: wordpress-campaign-part-03-the-appliance-is-not-a-scanning-proxy
topic: security-appliances
part: 3
status: draft
---

# Part 3 — The Appliance Is Not a Scanning Proxy

![Two ladders: the appliance and the estate](images/part3-hero.jpg)

*A firewall that scans the internet on someone else's behalf is a compromised trust boundary. The ladder below covers both sides — the appliance that was used, and the WordPress estate that was probed — because the campaign only worked by joining them.*

## The appliance ladder

1. **Inventory the management plane.** Which OPNsense (or equivalent) interfaces are reachable from the internet, and on which ports? Management belongs on a dedicated segment or VPN, not on a WAN address.
2. **Patch and verify.** Apply current OPNsense releases and check for unauthorised packages, cron entries and user accounts. The reporting does not establish the initial access vector; assume configuration or credential compromise until proven otherwise.
3. **Egress control.** A firewall should not be able to originate arbitrary outbound scanning. Restrict outbound from the appliance itself to the destinations it needs — update servers, resolvers, logging.
4. **Watch the logs.** Scanning campaigns generate DNS, flow and HTTP volume that differs from normal appliance behaviour; alert on it.
5. **Treat the host as suspect.** If the appliance served files to the internet, rebuild it from a known configuration rather than cleaning in place.

## The WordPress ladder

1. **Plugin inventory.** Check for the named plugins and versions: Contact Form 7 Drag and Drop, Forminator, File Manager, Ninja Forms File Uploads, Elementor Pro, Hash Form, and the no-CVE set. Remove what is unused.
2. **Uploads must not execute.** Enforce `php_flag engine off` / handler removal at the web-server level, not only per plugin, and audit `.htaccess` in upload directories.
3. **Shell hunting.** Search outside plugin folders — `/wp-content/`, themes, mu-plugins — for recently modified PHP files and known Alfa Team indicators.
4. **Persistence by schedule.** If cleanup runs hourly, an operator can re-upload. File-integrity monitoring closes that loop; a cleanup job does not.
5. **Telemetry.** Keep web-server and WAF logs long enough to answer whether a site was probed in the 22 December window, and alert on the campaign's user agents and paths where published.

## The corpus map

The security-appliances lane is the right frame: the NetScaler series on authentication bypass, the F5 BIG-IP series on the path from a malformed request to a minted token, and PAN-OS on the management plane as the real target. Each makes the same point this story makes — an internet-facing appliance is a trust boundary, and its management plane is the part that decides who owns it.

The book's repair chapters extend that to the estate behind the appliance: patch coverage, plugin hygiene and file integrity are boring controls that decide whether a 351,000-site scan finds anything at all. The series downloads carry the version matrices and verification recipes; the book carries the argument about which controls are structural.

## Why now

The scan volume was large and the confirmed compromises were six. That ratio is the lesson: most estates were patched. The appliance on the other side had no such excuse — it was doing work no firewall should do.

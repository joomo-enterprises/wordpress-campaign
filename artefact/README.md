# WordPress campaign — artefact set (Dec 2026)

No single product fix: the campaign used 14 2026 CVEs across plugins plus no-CVE
upload flaws, launched from an exposed OPNsense firewall. This is an estate-audit set.

## Contents

| Path | What it is |
|---|---|
| `AUDIT/audit-wordpress.sh` | Scans a WordPress tree: plugin versions against the named set, PHP execution in uploads, `.htaccess` PHP re-enable, mu-plugins, Alfa Team indicators. |
| `MITIGATION/opnsense-checklist.md` | Appliance-side review for OPNsense/edge firewalls used as scanning infrastructure. |
| `MITIGATION/uploads.htaccess` | Apache rule denying PHP execution in `wp-content/uploads`. |
| `MITIGATION/nginx-uploads.conf` | nginx equivalent for the same path. |
| `VERIFY/verify-hardening.sh` | Checks a config pair for the deny rules; exits 1 when missing. |
| `BUILD.md` / `BUILD.log` | Audit fixtures and hardening-config tests. |
| `MITIGATION/iocs.txt` | Named CVEs, shell name, persistence paths, campaign tooling tells. |

## Use

1. `bash AUDIT/audit-wordpress.sh /path/to/wordpress`
2. Patch or remove the named plugins; enforce no PHP execution in uploads at the
   web-server level; hunt for shells outside plugin folders.
3. On the appliance side, follow the OPNsense checklist: management plane off WAN,
   egress restrictions, rebuild if it served files.

## Provenance and limits

- Censys published 23 Dec 2026; The Hacker News 25 Dec 2026: 351,000+ sites scanned via Contact Form 7 Drag
  and Drop, 54,029 Forminator, 24,995 File Manager; six web shells across five
  organisations; appliance takeover method not established.
- Scripts run through `bash` (D: mount has no exec bit).

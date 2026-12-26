# WordPress campaign — a university OPNsense firewall as scan infrastructure (Dec 2026)

**Three-part watch story: a FreeBSD OPNsense firewall on an Indonesian university network served an operator's working directory and callbacks while a WordPress campaign scanned more than 351,000 sites for vulnerable upload plugins and planted the Alfa Team web shell on six.**

| Part | Title | Slug | Hero |
|---|---|---|---|
| 1 | The Firewall on the Wrong Side | `wordpress-campaign-part-01-the-firewall-on-the-wrong-side` | `part1-hero.jpg` |
| 2 | What a Scanner Leaves Behind | `wordpress-campaign-part-02-what-a-scanner-leaves-behind` | `part2-hero.jpg` |
| 3 | The Appliance Is Not a Scanning Proxy | `wordpress-campaign-part-03-the-appliance-is-not-a-scanning-proxy` | `part3-hero.jpg` |

Arc: the campaign and its launch point → persistence mechanics and the exposed toolkit → appliance and estate ladders, corpus bridge.

## Companion corpus

- Security-appliances lane: NetScaler (`netscaler-part-01…10`), F5 BIG-IP (`f5-bigip-part-01…10`), PAN-OS (`pan-os-part-01…10`).
- Book: *Staying Online with Artificial Intelligence* — trust boundaries and boring controls.
- Related watch stories: `skills-sh/` (uploaded code runs), `docker-engine/` (trust boundary mismatch).

## Facts and figures used

- Censys: `103.69.197[.]43` and `103.69.197[.]44`, one FreeBSD OPNsense firewall on an Indonesian university network; from 22 December 2026 served working directory, web shells and callback listeners.
- Scans: 351,000+ sites against Drag and Drop Multiple File Upload for Contact Form 7; 54,029 Forminator; 24,995 File Manager.
- Web shells: six sites, five organisations (DNA testing, workplace consulting, science communication, software company with two demo sites, one Ukrainian site); shell named Alfa Team; Telegram exfiltration.
- Toolkit: 14 CVEs from 2026 plus no-CVE plugins; named CVEs include CVE-2026-0740, -5718, -15748, -32475, -87902, -106125.
- Persistence: `.htaccess` re-enabling PHP in upload folders; copies in `/wp-content/`; re-upload after hourly cleanup.
- Leakage: 1,103 exposed attacker files — 424 Python scripts, 50 shell scripts, 15 compiled scanners, payloads, target lists, compromise records; 7/15 scanners reference an OpenCode temp path; build paths `/Users/alireza/anbar/`, `/root/anbar/`; UTC+03:30 clock offset; attribution not established.

## Sources (retrieved 2026-12-26)

- The Hacker News: <https://thehackernews.com/2026/12/attacker-abuses-universitys-firewall-in.html>
- Censys research: <https://censys.com/blog/operator-mass-exploits-wordpress-file-upload-plugins-university-firewall/>

Status: draft; three heroes and a cover banner rendered; artefact bundle built and checksummed. The reporting does not establish how the appliance was taken over; the story states only what was observed.

---
title: "The Firewall on the Wrong Side"
slug: wordpress-campaign-part-01-the-firewall-on-the-wrong-side
topic: security-appliances
part: 1
status: draft
---

# Part 1 — The Firewall on the Wrong Side

![A campus appliance, an outbound scanner, a campaign with a home address](images/part1-hero.jpg)

*Two addresses belonging to an Indonesian university resolved to a single FreeBSD OPNsense firewall. From 22 December 2026 that firewall served an operator's working directory, web shells and callback listeners, while the campaign behind it scanned more than 351,000 WordPress sites.*

## What happened

- Censys researchers Andrew Northern and Mark Ellzey reported that `103.69.197[.]43` and `103.69.197[.]44` belong to an Indonesian university network and are one FreeBSD-based OPNsense firewall. From 22 December 2026, the firewall served the operator's working directory, web shell payloads and callback listeners.
- The campaign targets WordPress sites running vulnerable file-upload plugins. More than 351,000 sites were scanned in a single operation against Drag and Drop Multiple File Upload for Contact Form 7, followed by 54,029 sites listed for Forminator — an exploit sent to 23 — and 24,995 listed for File Manager, where the plugin was found on 7. Of 325,000 web hosts fetched, 32,040 ran WordPress.
- The purpose is familiar: find sites running vulnerable plugins, exploit file-upload handling, deploy a web shell named Alfa Team for persistent access, and send details of the compromised site to the operator over Telegram.
- Documented success was small relative to the scan volume: web shells on six websites across five organisations — a DNA testing company, a workplace consulting firm, a science communication project, a software company with two demo sites, and one Ukrainian site.
- The toolkit references 14 vulnerabilities disclosed in 2026 across 13 WordPress plugins and WordPress core, plus attacks on plugins with no assigned CVE. The list includes CVE-2026-0740 (Ninja Forms), CVE-2026-5718 (Contact Form 7 Drag and Drop), CVE-2026-15748 (Forminator), CVE-2026-32475 (Elementor Pro), CVE-2026-87902 (WordPress Core) and CVE-2026-106125 (Sneeit Framework).

## Why a firewall is the story

A scanning campaign is normally background noise. What makes this one a disclosure is the launch point: an internet-facing appliance belonging to an institution, doing outbound work that no university firewall has a reason to do. The appliance is both victim and infrastructure, and the reporting does not establish how it was taken over — only that its addresses served the operator's files.

For defenders, the lesson splits in two: the WordPress sites are the target set, and the appliance is the trust boundary that failed on the other side of the wire.

**Next: Part 2 — what the operator left publicly readable, and why cleanup inside a plugin directory is not persistence control.**

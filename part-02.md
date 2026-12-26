---
title: "What a Scanner Leaves Behind"
slug: wordpress-campaign-part-02-what-a-scanner-leaves-behind
topic: security-appliances
part: 2
status: draft
---

# Part 2 — What a Scanner Leaves Behind

![The upload folder, the second copy, the hourly cleanup that loses](images/part2-hero.jpg)

*The campaign's persistence design is a small lesson in why deleting a web shell is not the same as removing access. On at least one Contact Form 7 site, an uploaded .htaccess turned PHP execution back on in the upload directory.*

## The mechanics

- The attack sends unauthenticated requests to public plugin endpoints and exploits file-upload handling in plugins that allow executable content to land in a web-reachable folder.
- On Contact Form 7 sites, the operator uploaded an `.htaccess` file that re-enabled PHP execution in the upload folder, turning a directory that should serve files into one that runs them.
- Persistence: copies of the web shell were placed outside the directories plugins clean. On one site a second copy went into `/wp-content/`; on another, the operator re-uploaded the shell after the plugin's hourly cleanup removed it.
- Successful sites received a web shell named Alfa Team; site details were sent to the operator through Telegram.

## What was left in the open

Censys found 1,103 publicly accessible files belonging to the attacker: 424 Python scripts, 50 shell scripts, 15 compiled scanners, web shell payloads, target lists and records of successful compromises.

- Seven of the 15 compiled scanners referenced a temporary path associated with OpenCode, an open-source AI coding agent — a hint of AI-assisted tooling, not proof of it.
- The scripts show rapid revision: 171 of 474 script names end in a version number, and 56 scripts target a single non-profit's site to test its forms and firewall.
- Build paths name a macOS workstation (`/Users/alireza/anbar/`) and a server (`/root/anbar/`). An archive created on 22 December records a clock offset of UTC+03:30, which overlaps Iran Standard Time. Attribution is not established.

## The exposure questions

- Which upload directories on your WordPress estate can execute PHP, and which plugins write there?
- Does plugin cleanup run on a schedule that an operator can simply outwait?
- Do you monitor for web shells outside plugin directories — `/wp-content/`, theme folders, mu-plugins?
- Which internet-facing appliances on your network can originate arbitrary outbound scans, and would you notice if one did?

**Next: Part 3 — the appliance is not a scanning proxy: controls for both sides of this campaign.**

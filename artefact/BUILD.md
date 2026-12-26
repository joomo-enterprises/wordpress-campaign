# Test record — WordPress audit and uploads hardening

Run 2026-12-26 against a real WordPress 7.2 install (wordpress.org tarball) plus the
Forminator plugin downloaded from wordpress.org, then against planted compromise files.

## Real-install audit (from `BUILD.log`)

| Stage | Tree | Result |
|---|---|---|
| 1 | pristine WordPress 7.2 | `none of the named plugins installed` — exit 0 |
| 2 | + Forminator 1.59.1 from wordpress.org | `PRESENT: forminator version 1.59.1 — REVIEW` — exit 1 |
| 3 | + shell in uploads + PHP-enabling .htaccess | `PHP IN UPLOADS` and `.htaccess enables PHP` findings — exit 1 |

Stage 3 also shows the Alfa Team string detection firing on the planted shell.

## Fixes this run forced

- A present named plugin now sets a failing exit; it previously only printed PRESENT and
  exited 0, which is wrong for an audit.
- The main plugin file is found by `Plugin Name:` rather than by `find | head`, so the
  version header is read (1.59.1, not "unknown").
- Plugin archives that unpack a nested folder are handled by a recursive fallback.

## Hardening verifier (same run set)

| Config set | Expected | Observed |
|---|---|---|
| delivered `uploads.htaccess` + `nginx-uploads.conf` | all rules present | `result: hardening present`, exit 0 |
| fixture with no deny rules | missing rules | 5 failures, exit 1 |

## Deploying

- Apache: place `uploads.htaccess` at `wp-content/uploads/.htaccess`. The deny works only
  where `AllowOverride` includes `FileInfo` and `Options`; otherwise put the same
  `<FilesMatch>` block in the vhost.
- nginx: include `nginx-uploads.conf` inside the server block. Regex `location` blocks win
  over prefix blocks, so the PHP deny applies before any generic handler.
- After applying, request a known `.php` path under uploads and confirm 403.

## Limit

This stops execution of files that reach the uploads tree; it does not remove shells
already placed elsewhere in `wp-content`. The audit hunts those (Alfa Team strings, PHP
in uploads, mu-plugins inventory), but it is a signature-and-structure check, not a
malware scanner.

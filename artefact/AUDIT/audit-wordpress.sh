#!/usr/bin/env bash
# audit-wordpress.sh — estate check for the December 2026 WordPress campaign.
#
# Usage: audit-wordpress.sh /path/to/wordpress
#
# Checks:
#   1. plugin versions for the named plugin set
#   2. PHP files and PHP-enabling .htaccess inside wp-content/uploads
#   3. mu-plugins inventory
#   4. recent PHP files in wp-content (30 days)
#   5. Alfa Team web-shell indicator strings
#
# Exit 0 = no findings, 1 = findings.

set -u
EXIT=0
say() { printf '%s\n' "$*"; }

ROOT="${1:-.}"
WPC="$ROOT/wp-content"

if [ ! -d "$WPC" ]; then
  say "error: $WPC not found — pass the WordPress root"
  exit 2
fi

say "WordPress campaign audit — December 2026"
say "root: $ROOT"
say ""

say "named plugin set:"
NAMED="contact-form-7 forminator file-manager ninja-forms elementor-pro hash-form bricksforge locate-and-filter product-input-fields wp-event-aggregator poodle-podcast-publisher sneeit"
found=0
for slug in $NAMED; do
  for dir in "$WPC/plugins/$slug"*; do
    [ -d "$dir" ] || continue
    found=1
    main=""
    for f in "$dir"/*.php; do
      [ -f "$f" ] || continue
      if grep -qm1 'Plugin Name:' "$f" 2>&1; then main="$f"; break; fi
    done
    [ -z "$main" ] && main=$(find "$dir" -maxdepth 1 -name '*.php' -type f 2>&1 | head -1)
    # Some archives unpack a nested plugin folder; look one level deeper.
    [ -z "$main" ] && main=$(grep -rlm1 --include='*.php' 'Plugin Name:' "$dir" 2>&1 | head -1)
    ver="unknown"
    if [ -n "$main" ]; then
      v=$(grep -m1 -iE '^[[:space:]]*(\*[[:space:]]*)?Version:' "$main" 2>&1 | sed 's/.*[Vv]ersion:[[:space:]]*//')
      [ -n "$v" ] && ver="$v"
    fi
    say "  PRESENT: $(basename "$dir")  version $ver  — REVIEW against the fixed release"
    EXIT=1
  done
done
[ "$found" -eq 0 ] && say "  none of the named plugins installed"
say ""

say "uploads — executable content:"
up="$WPC/uploads"
if [ -d "$up" ]; then
  php=$(find "$up" -type f -name '*.php' 2>&1)
  ht=$(find "$up" -type f -name '.htaccess' 2>&1)
  case "$php" in
    '') say "  no .php files in uploads" ;;
    *) printf '%s\n' "$php" | sed 's/^/  PHP IN UPLOADS: /'; EXIT=1 ;;
  esac
  for f in $ht; do
    bad=$(grep -nE 'php_flag|php_value|AddType|AddHandler|SetHandler' "$f" 2>&1)
    case "$bad" in
      '') say "  .htaccess present, no PHP directives: $f" ;;
      *) say "  WARNING: .htaccess enables PHP: $f"; printf '%s\n' "$bad" | sed 's/^/      /'; EXIT=1 ;;
    esac
  done
else
  say "  no uploads directory"
fi
say ""

say "mu-plugins:"
if [ -d "$WPC/mu-plugins" ]; then
  mu=$(find "$WPC/mu-plugins" -maxdepth 1 -type f -name '*.php' 2>&1)
  case "$mu" in '') say "  none" ;; *) printf '%s\n' "$mu" | sed 's/^/  /' ;; esac
else
  say "  none"
fi
say ""

say "recent PHP in wp-content (last 30 days):"
recent=$(find "$WPC" -type f -name '*.php' -mtime -30 2>&1 | head -20)
case "$recent" in '') say "  none" ;; *) printf '%s\n' "$recent" | sed 's/^/  /' ;; esac
say ""

say "Alfa Team / shell indicators:"
hits=$(grep -rIl -E 'Alfa Team|alfateam' "$WPC" 2>&1 | head -10)
case "$hits" in
  '') say "  no indicator strings found" ;;
  *) printf '%s\n' "$hits" | sed 's/^/  FOUND: /'; EXIT=1 ;;
esac
say ""

say "Remediation: patch or remove named plugins, forbid PHP execution in uploads at the"
say "web-server level, hunt shells in wp-content and mu-plugins, review logs for 22 Dec."
exit "$EXIT"

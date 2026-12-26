#!/usr/bin/env bash
# verify-hardening.sh — check that an uploads hardening config actually denies PHP.
#
# Usage: verify-hardening.sh [apache-htaccess] [nginx-conf]
# Defaults: ../MITIGATION/uploads.htaccess and ../MITIGATION/nginx-uploads.conf
# Exit 0 = both configs carry the required rules, 1 = a rule is missing,
# 2 = file not found.

set -u
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
A="${1:-$SCRIPT_DIR/../MITIGATION/uploads.htaccess}"
N="${2:-$SCRIPT_DIR/../MITIGATION/nginx-uploads.conf}"
say() { printf '%s\n' "$*"; }
FAIL=0

check() {
  label="$1"; file="$2"; pattern="$3"
  if [ ! -f "$file" ]; then say "MISSING FILE: $file"; FAIL=1; return; fi
  if grep -qiE "$pattern" "$file"; then say "PASS: $label"; else say "FAIL: $label ($file)"; FAIL=1; fi
}

say "uploads hardening check"
say "apache: $A"
check "apache denies PHP files"      "$A" 'FilesMatch[^>]*php'
check "apache uses Require denied"   "$A" 'Require all denied'
check "apache disables CGI"          "$A" 'Options -ExecCGI'
say "nginx: $N"
check "nginx targets uploads path"   "$N" '/wp-content/uploads/'
check "nginx denies PHP in uploads"  "$N" 'deny all'

say ""
if [ "$FAIL" -eq 0 ]; then say "result: hardening present"; else say "result: hardening incomplete"; fi
exit "$FAIL"

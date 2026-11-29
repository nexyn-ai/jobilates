#!/bin/bash
# Fails if the repository contains things that must never be public: email addresses (other than the
# public contact), phone numbers, IBANs, API keys or private keys, or placeholders left from a template.
# Runs on every push and before every release (.github/workflows/check-and-release.yml).
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
FAIL=0
files() { if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then git ls-files; else find . -type f -not -path './.git/*' -not -path './dist/*' | sed 's#^\./##'; fi; }
hit() { echo "FOUND ($1):"; echo "$2"; FAIL=1; }
EMAILS=$(files | grep -v '^LICENSE$' | xargs grep -n -E -o '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' 2>/dev/null | grep -v -E 'contact@nexyn-ai\.com|noreply@anthropic\.com' || true)
[ -n "$EMAILS" ] && hit "email address" "$EMAILS"
PHONE_RE='(\+[0-9]{2}[ -]?)?\(?0?[0-9]{2,4}\)?[ /-]?[0-9]{3,4}[ /-]?[0-9]{3,5}'
PHONES=$(files | grep -v '^LICENSE$' | xargs grep -n -E "$PHONE_RE" 2>/dev/null | sed -E 's#https?://[^ )>]*##g' | grep -E "$PHONE_RE" | grep -v -E '[0-9]{1,3}(,[0-9]{3})+|20[0-9]{2}|[0-9]{2,3},[0-9]{3}' || true)
[ -n "$PHONES" ] && hit "possible phone number (check by hand)" "$PHONES"
SECRETS=$(files | xargs grep -n -E 'DE[0-9]{2} ?[0-9]{4} ?[0-9]{4}|sk-[A-Za-z0-9]{20,}|AIza[0-9A-Za-z_-]{20,}|ghp_[A-Za-z0-9]{20,}|BEGIN [A-Z ]*PRIVATE KEY' 2>/dev/null || true)
[ -n "$SECRETS" ] && hit "IBAN, key or token" "$SECRETS"
PLACE=$(files | grep -v -E '^(\.github/|tools/check_public\.sh)' | xargs grep -n '{{' 2>/dev/null || true)
[ -n "$PLACE" ] && hit "template placeholder" "$PLACE"
if [ "$FAIL" = 0 ]; then echo "Public check: OK"; else echo "Public check: FAILED"; fi
exit $FAIL

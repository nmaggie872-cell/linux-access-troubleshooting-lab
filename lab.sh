#!/usr/bin/env bash
set -eu
if [ "$(id -u)" = 0 ]; then echo 'Run as a non-root user.'; exit 1; fi
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
file="$work/report.txt"
printf 'Simulated report\n' > "$file"
chmod 000 "$file"
echo '--- Diagnosis ---'
whoami
id
ls -ld "$work"
ls -l "$file"
if cat "$file"; then echo 'FAIL: unexpected access'; exit 1; else echo 'Expected read failure observed'; fi
echo '--- Resolution ---'
chmod u=r,go= "$file"
ls -l "$file"
test "$(cat "$file")" = 'Simulated report'
test "$(stat -c %a "$file")" = 400
cat "$file"
echo 'PASS: owner read restored; mode 400 verified'

#!/bin/bash
# Small fixes so 2009-era Eclair builds on a modern 64-bit machine.
# Usage: patches.sh <path to eclair source>
# When a build fails, new fixes get added here.
set -e
cd "$1"

# 0) Clean up the device tree files in case copy-paste added junk:
#    Windows line endings, ``` code-fence lines, or a stray "make" /
#    "yaml" / "bash" label line at the very top.
for f in vendor/samsung/s6102/*; do
  sed -i -e 's/\r$//' -e '/^```/d' "$f"
  sed -i -e '1{/^\(make\|yaml\|bash\|sh\|text\)[[:space:]]*$/d}' "$f"
done

# 1) Eclair insists on Java 1.5, which can't be downloaded without an
#    Oracle login. Java 6 works for Eclair, so accept 1.5 or 1.6.
sed -i 's/1\\.5\[/1\\.[56][/g' build/core/main.mk

# 2) Build host tools as 32-bit, which is what Eclair's code assumes.
if ! grep -q 'S6102-M32' build/core/combo/linux-x86.mk; then
  cat >> build/core/combo/linux-x86.mk <<'EOF'

# S6102-M32: force 32-bit host binaries on a 64-bit build machine
$(combo_target)GLOBAL_CFLAGS  += -m32
$(combo_target)GLOBAL_LDFLAGS += -m32
EOF
fi

echo "patches applied"
echo "First line of BoardConfig.mk is now:"
head -n 1 vendor/samsung/s6102/BoardConfig.mk

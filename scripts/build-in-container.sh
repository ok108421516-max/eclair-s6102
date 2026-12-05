#!/bin/bash
# Runs inside an Ubuntu 12.04 container. Ubuntu 12.04 has make 3.81
# (newer make breaks old AOSP) and gcc 4.4 (close to what Eclair used).
set -e

# 12.04 is retired, so its packages live on old-releases.ubuntu.com
sed -i 's|http://[a-z.]*ubuntu.com|http://old-releases.ubuntu.com|g' /etc/apt/sources.list
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --force-yes \
  openjdk-6-jdk git-core gnupg flex bison gperf build-essential zip unzip curl \
  zlib1g-dev libc6-dev libncurses5-dev x11proto-core-dev libx11-dev \
  libreadline6-dev libgl1-mesa-dev python \
  gcc-4.4 g++-4.4 gcc-4.4-multilib g++-4.4-multilib \
  lib32z1-dev lib32ncurses5-dev

# Use gcc 4.4 instead of 12.04's default 4.6
for t in gcc g++ cpp cc; do
  src=$t; [ "$t" = cc ] && src=gcc
  ln -sf /usr/bin/$src-4.4 /usr/local/bin/$t
done

cd /src
export USER=root
export TARGET_PRODUCT=s6102
export TARGET_BUILD_VARIANT=eng
export TARGET_BUILD_TYPE=release

echo "Building with $(nproc) cores..."
set +e
# -k = keep going after an error, so one run shows ALL the errors
# instead of stopping at the first one.
make -k -j"$(nproc)" 2>&1 | tee /src/build.log
status=${PIPESTATUS[0]}

# Put a short error summary at the end of the log
{
  echo
  echo "================ ERROR SUMMARY ================"
  grep -n -E "error:|\*\*\* |Error [0-9]" /src/build.log | grep -v "Waiting for unfinished" | head -60
} >> /src/build.log
exit $status

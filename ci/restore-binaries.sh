#!/bin/sh
# Binary files (fonts, launcher icons, gradle-wrapper.jar) GitHub par base64
# pack ke roop me rakhe hain, kyunki snapshot push sirf text files leta hai.
# Yah script unhe byte-exact wapas unki jagah par rakhta hai.
# Repo ke root se chalao:  sh ci/restore-binaries.sh
set -e
cd "$(dirname "$0")/.."
base64 -d ci/binaries.tar.gz.b64 | tar -xzf -
echo "Binary files restore ho gaye."

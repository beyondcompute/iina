#!/usr/bin/env bash
set -euo pipefail

# Local development build of IINA.
#
# IINA embeds libmpv and its many dependency dylibs (see deps/lib). On Apple
# Silicon (arm64) macOS refuses to launch code whose bundle is not signed and
# kills the process with SIGKILL "Code Signature Invalid" (CODESIGNING /
# Invalid Page). The whole bundle -- including every embedded dylib -- must
# therefore be at least ad-hoc signed.
#
# We ad-hoc sign ("-"), which needs no Apple developer account, and clear
# DEVELOPMENT_TEAM so Xcode doesn't try to resolve a provisioning profile for
# IINA's own team (whose certificates we don't have).
#
# Do NOT pass CODE_SIGNING_ALLOWED=NO: that skips the signing phase, leaving the
# embedded dylibs unsigned, and the resulting app cannot launch on Apple Silicon.

BUILD_DIR="$PWD/build"

xcodebuild \
  -project iina.xcodeproj \
  -scheme iina \
  -configuration Beta \
  CONFIGURATION_BUILD_DIR="$BUILD_DIR" \
  CODE_SIGN_STYLE=Manual \
  CODE_SIGN_IDENTITY="-" \
  DEVELOPMENT_TEAM="" \
  PROVISIONING_PROFILE_SPECIFIER=""

echo "Built: $BUILD_DIR/IINA.app"

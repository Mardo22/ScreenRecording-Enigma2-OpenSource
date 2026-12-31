#!/bin/sh
# Screen Recording - Designed by Mardo22 - installer for OE-Alliance Enigma2 images.
# Run it yourself on the receiver (telnet / SSH as root):
#   wget -qO /tmp/sr-install.sh https://github.com/Mardo22/ScreenRecording-Enigma2-OpenSource/releases/latest/download/install.sh && sh /tmp/sr-install.sh
# or copy install.sh, SHA256SUMS.txt and the .ipk files into one folder on the receiver and run
#   sh install.sh            (the files next to the script are used, nothing is downloaded)
#   sh install.sh --check    (only finds and checks the package, installs nothing)
# It finds the CPU architecture and the Python version, picks the matching package, checks its
# SHA-256 and installs it with opkg. If no package fits, it stops and changes nothing.

VERSION="1.3.1"
TAG="v1.3.1"
REPO="Mardo22/ScreenRecording-Enigma2-OpenSource"     # GitHub repository
BASE="https://github.com/$REPO/releases/download/$TAG"
PKG="enigma2-plugin-extensions-screenrecording"
# One package serves all the Python versions in PYTAG. Supported: "python-version architecture"
PYTAG="3.13-3.14"
BUILDS="3.13 armv7ahf-neon
3.14 armv7ahf-neon"

CHECK=0
[ "$1" = "--check" ] && CHECK=1   # find + download + SHA-256 check only, no installation

say() { echo "Screen Recording: $*"; }
fail() { echo "Screen Recording: $*" >&2; echo "Nothing was installed." >&2; rm -rf "$TMPD"; exit 1; }

[ "$(id -u)" = "0" ] || fail "please run as root."
command -v opkg >/dev/null 2>&1 || fail "opkg not found - this installer is for OE-Alliance images (OpenBlackHole, OpenATV, EGAMI ...)."
[ -d /usr/lib/enigma2/python/Plugins ] || fail "Enigma2 not found on this receiver."
command -v sha256sum >/dev/null 2>&1 || fail "sha256sum not found - the package cannot be checked."

PYV=$(python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])' 2>/dev/null)
[ -n "$PYV" ] || fail "python3 not found."
ARCHS=$(opkg print-architecture 2>/dev/null | awk '$1 == "arch" {print $2}')
IMG=$(grep -v -i '^welcome' /etc/issue 2>/dev/null | grep -m1 -E '^[A-Za-z]' | sed 's/ *\\.*$//')
say "receiver: ${IMG:-unknown image}, Python $PYV, architectures: $(echo $ARCHS)"

FILE=""
while read -r bpy barch; do
    [ "$bpy" = "$PYV" ] || continue
    for a in $ARCHS; do
        if [ "$a" = "$barch" ]; then FILE="${PKG}_${VERSION}_py${PYTAG}_${barch}.ipk"; break 2; fi
    done
done <<EOF
$BUILDS
EOF
if [ -z "$FILE" ]; then
    fail "there is no package for Python $PYV on this receiver. Packages exist for:
$(echo "$BUILDS" | sed 's/^/  Python /')"
fi
say "package: $FILE"

TMPD=$(mktemp -d /tmp/sr-install.XXXXXX) || fail "cannot create a temporary folder."
HERE=$(cd "$(dirname "$0")" 2>/dev/null && pwd)
if [ -f "$HERE/$FILE" ] && [ -f "$HERE/SHA256SUMS.txt" ]; then
    say "using the files next to the installer ($HERE)"
    cp "$HERE/$FILE" "$HERE/SHA256SUMS.txt" "$TMPD/" || fail "cannot copy the files."
else
    case "$REPO" in *REPO-NAME*) fail "the files are not next to the installer and no download address is set.";; esac
    get() {
        if command -v curl >/dev/null 2>&1; then curl -fsSL -o "$2" "$1"; else wget -q -O "$2" "$1"; fi
    }
    say "downloading from GitHub ..."
    get "$BASE/SHA256SUMS.txt" "$TMPD/SHA256SUMS.txt" || fail "download of SHA256SUMS.txt failed (internet? GitHub?)."
    get "$BASE/$FILE" "$TMPD/$FILE" || fail "download of $FILE failed (internet? GitHub?)."
fi

WANT=$(awk -v f="$FILE" '$2 == f || $2 == "*"f {print $1}' "$TMPD/SHA256SUMS.txt")
[ -n "$WANT" ] || fail "$FILE is not listed in SHA256SUMS.txt."
GOT=$(sha256sum "$TMPD/$FILE" | awk '{print $1}')
[ "$WANT" = "$GOT" ] || fail "SHA-256 check FAILED - the file is damaged or not the original.
  expected $WANT
  got      $GOT"
say "SHA-256 ok"
if [ "$CHECK" = "1" ]; then
    rm -rf "$TMPD"
    say "check only (--check): the package fits this receiver, nothing was installed."
    exit 0
fi

if opkg list-installed 2>/dev/null | grep -q "^$PKG "; then
    say "removing the installed version first (your recordings are kept) ..."
    opkg remove "$PKG" || fail "the installed version could not be removed."
fi
opkg install "$TMPD/$FILE" || fail "opkg could not install the package (see the messages above)."
rm -rf "$TMPD"
say "installed $VERSION. Restart the GUI (Menu > Standby / Restart > Restart GUI) to use it."
exit 0

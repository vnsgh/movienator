#!/bin/sh
# movienator installer - works on any Linux (and macOS) with Python 3.8+.
#
#   ./install.sh              install system-wide to /usr/local/bin (uses sudo/doas)
#   ./install.sh --user       install for your user only (~/.local/bin, no root)
#   ./install.sh --uninstall  remove it (your movie data is kept)
set -eu

REPO="${MOVIENATOR_REPO:-YOUR_USERNAME/movienator}"
BRANCH="${MOVIENATOR_BRANCH:-main}"
URL="https://raw.githubusercontent.com/$REPO/$BRANCH/movienator"
NAME="movienator"
MARKER="movienator - a keyboard-driven"

say() { printf '  %s\n' "$*"; }
die() { printf '  ✗ %s\n' "$*" >&2; exit 1; }

mode=system
action=install
for arg in "$@"; do
  case "$arg" in
    --user) mode=user ;;
    --uninstall) action=uninstall ;;
    -h|--help) sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) die "Unknown option: $arg (try --help)" ;;
  esac
done

# ── where to install ──
SUDO=""
if [ "$mode" = user ]; then
  DEST="$HOME/.local/bin"
else
  DEST="/usr/local/bin"
  if [ "$(id -u)" -ne 0 ]; then
    if command -v sudo >/dev/null 2>&1; then SUDO=sudo
    elif command -v doas >/dev/null 2>&1; then SUDO=doas
    else say "No sudo/doas found, installing for your user only."; DEST="$HOME/.local/bin"
    fi
  fi
fi

# ── uninstall ──
if [ "$action" = uninstall ]; then
  for d in /usr/local/bin "$HOME/.local/bin"; do
    if [ -f "$d/$NAME" ]; then
      if [ -w "$d" ]; then rm -f "$d/$NAME"; else ${SUDO:-sudo} rm -f "$d/$NAME"; fi
      say "✓ Removed $d/$NAME"
    fi
  done
  say "Your movies are kept in ~/.local/share/$NAME and settings in ~/.config/$NAME"
  exit 0
fi

# ── requirements ──
command -v python3 >/dev/null 2>&1 || die "python3 not found. Install it first:
      Arch: sudo pacman -S python   Debian/Ubuntu: sudo apt install python3
      Fedora: sudo dnf install python3   openSUSE: sudo zypper install python3"
python3 -c 'import sys; sys.exit(sys.version_info < (3, 8))' || die "Python 3.8 or newer is required."
python3 -c 'import curses, sqlite3' 2>/dev/null || die "Python is missing curses or sqlite3.
      Debian/Ubuntu: sudo apt install python3 libncurses6   Alpine: apk add python3 ncurses"

# ── get the file (next to this script, or download it) ──
TMP=""
trap '[ -z "$TMP" ] || rm -f "$TMP"' EXIT
HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd || true)"
if [ -n "$HERE" ] && [ -f "$HERE/$NAME" ] && grep -q "$MARKER" "$HERE/$NAME" 2>/dev/null; then
  SRC="$HERE/$NAME"
else
  case "$REPO" in YOUR_USERNAME/*) die "Set your GitHub repo first:  MOVIENATOR_REPO=you/movienator sh install.sh" ;; esac
  TMP="$(mktemp)"
  say "Downloading from github.com/$REPO ..."
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$URL" -o "$TMP" || die "Download failed: $URL"
  elif command -v wget >/dev/null 2>&1; then wget -qO "$TMP" "$URL" || die "Download failed: $URL"
  else die "Need curl or wget to download."; fi
  grep -q "$MARKER" "$TMP" || die "Downloaded file doesn't look right. Check the repo name."
  SRC="$TMP"
fi

# ── install ──
$SUDO mkdir -p "$DEST"
$SUDO install -m 755 "$SRC" "$DEST/$NAME"
say "✓ Installed to $DEST/$NAME"

case ":$PATH:" in
  *":$DEST:"*) ;;
  *) say "! $DEST is not in your PATH. Add this to your shell config (~/.bashrc, ~/.zshrc):"
     say "    export PATH=\"$DEST:\$PATH\""
     say "  (fish: fish_add_path $DEST)" ;;
esac

say ""
say "Run it with:  movienator"
say "First time: press @ and paste your free TMDB key (themoviedb.org/settings/api)"

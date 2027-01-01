#!/bin/sh
# Installs Mytool from its releases on GitHub, after it checked the SHA-256 of the download:
#
#   curl -fsSL https://hemocyte.github.io/mytool/install.sh | sh
#
# Only the program is new after that, in ~/.local/bin. This never uses sudo. The options are below.
set -eu

name=Mytool
program=mytool
platforms="linux-x64 linux-arm64 macos-arm64"
releases=https://github.com/hemocyte/$program/releases

usage() {
  cat <<END
usage: install.sh [--version VERSION] [--to FOLDER]

Installs $name from $releases

  --version VERSION   this version, instead of the newest one
  --to FOLDER         into this folder, instead of ~/.local/bin
  --help              prints this
END
}

fail() {
  echo "install: $*" >&2
  exit 1
}

fetch() {
  curl --proto '=https' --fail --silent --show-error --location --retry 2 --connect-timeout 20 "$@"
}

platform() {
  case "$(uname -s) $(uname -m)" in
    "Linux x86_64" | "Linux amd64") echo linux-x64 ;;
    "Linux aarch64" | "Linux arm64") echo linux-arm64 ;;
    "Darwin arm64") echo macos-arm64 ;;
    # A shell that runs through Rosetta on a Mac with Apple silicon says x86_64.
    "Darwin x86_64") if [ "$(sysctl -n sysctl.proc_translated 2> /dev/null)" = 1 ]; then echo macos-arm64; else echo macos-x64; fi ;;
    *) echo "$(uname -s)-$(uname -m)" ;;
  esac
}

checksum() {
  if command -v sha256sum > /dev/null; then sha256sum < "$1"; else shasum -a 256 < "$1"; fi | cut -d ' ' -f 1
}

# Everything is in functions, so that a download that's cut off does nothing.
main() {
  version=
  folder=
  while [ $# -gt 0 ]; do
    case $1 in
      --version | --to) [ $# -gt 1 ] && [ -n "$2" ] || fail "$1 needs a value" ;;
    esac
    case $1 in
      --version) version=${2#v} && shift 2 ;;
      --version=?*) version=${1#*=} && version=${version#v} && shift ;;
      --to) folder=$2 && shift 2 ;;
      --to=?*) folder=${1#*=} && shift ;;
      --help) usage && exit ;;
      *) usage >&2 && fail "there's no option $1" ;;
    esac
  done
  if [ -z "$folder" ]; then folder=${HOME:?}/.local/bin; fi

  for needed in curl gzip tar; do
    command -v "$needed" > /dev/null || fail "this needs $needed, which isn't installed"
  done
  command -v sha256sum > /dev/null || command -v shasum > /dev/null || fail "this needs sha256sum or shasum"
  platform=$(platform)
  case " $platforms " in
    *" $platform "*) ;;
    *) fail "there's no $name for this system ($platform), only for $platforms" ;;
  esac

  if [ -z "$version" ]; then
    # GitHub answers with the address of the newest release, which ends in its version.
    newest=$(fetch --head --output /dev/null --write-out '%{url_effective}' "$releases/latest") || fail "couldn't ask GitHub for the newest version"
    version=${newest##*/tag/v}
  fi
  case $version in
    *[!0-9A-Za-z.-]* | [!0-9]* | "") fail "\"$version\" isn't a version such as 0.1.0" ;;
  esac

  archive=$program-$version-$platform
  work=$(mktemp -d)
  new=
  trap 'rm -rf "$work" ${new:+"$new"}' EXIT
  trap 'exit 1' HUP INT TERM
  fetch --output "$work/SHA256SUMS" "$releases/download/v$version/SHA256SUMS" || fail "couldn't get $name $version. All versions are at $releases"
  wanted=$(while read -r sum file; do [ "${file#\*}" != "$archive.tar.gz" ] || echo "$sum"; done < "$work/SHA256SUMS")
  [ -n "$wanted" ] || fail "$name $version has no program for $platform"
  fetch --output "$work/$archive.tar.gz" "$releases/download/v$version/$archive.tar.gz" || fail "couldn't get $archive.tar.gz"
  [ "$(checksum "$work/$archive.tar.gz")" = "$wanted" ] || fail "the checksum of $archive.tar.gz is wrong, so nothing was installed"
  gzip -dc "$work/$archive.tar.gz" | tar -xf - -C "$work" "$archive/$program"

  mkdir -p "$folder" 2> /dev/null && [ -w "$folder" ] || fail "you may not change files in $folder. Choose another folder with --to"
  folder=$(CDPATH='' cd -- "$folder" && pwd)
  [ ! -d "$folder/$program" ] || fail "$folder/$program is a folder"
  # In the same folder, because only that way one step replaces an older version, also while that's running.
  new=$folder/.$program-new-$$
  cp "$work/$archive/$program" "$new"
  chmod 755 "$new"
  # These mean that the system can't run it. What the program thinks of the option doesn't matter.
  "$new" --version > /dev/null 2>&1 || [ $? -lt 126 ] || fail "$name $version doesn't start on this system, so nothing was installed"
  mv -f "$new" "$folder/$program"
  new=
  echo "Installed $name $version as $folder/$program"

  case ":$PATH:" in
    *":$folder:"*)
      first=$(command -v "$program" || :)
      if [ "$first" != "$folder/$program" ]; then echo "Your shell finds another one first: $first"; fi
      ;;
    *)
      echo
      echo "That folder isn't in your PATH yet. Add this line to the file that your shell reads at the start,"
      echo "such as ~/.bashrc or ~/.zshrc:"
      echo
      echo "  export PATH=\"$folder:\$PATH\""
      ;;
  esac
}

main "$@"

#!/bin/sh
# Prints Formula/seizurecheck.rb for release VERSION of seizurecheck, with the SHA-256 of each
# archive taken from that release's checksums.txt at CHECKSUMS:
#
#   .github/scripts/write-formula.sh 0.1.0 checksums.txt > Formula/seizurecheck.rb
set -eu

[ "$#" -eq 2 ] || {
  echo "usage: $0 VERSION CHECKSUMS" >&2
  exit 2
}
version=$1
checksums=$2
case "$version" in
  *[!0-9A-Za-z.+-]* | "") echo "not a version: $version" >&2; exit 2 ;;
  *) ;;
esac

# The SHA-256 that checksums.txt lists for the archive of TARGET, matched by its whole name.
sha256() {
  name="seizurecheck-$version-$1.tar.gz"
  digest=$(awk -v line="SHA256 ($name) = " \
    'index($0, line) == 1 { print substr($0, length(line) + 1); exit }' "$checksums")
  case "$digest" in
    *[!0-9a-f]* | "") echo "checksums.txt has no SHA-256 line for $name" >&2; exit 1 ;;
    *) ;;
  esac
  [ "${#digest}" -eq 64 ] || { echo "the SHA-256 of $name is not 64 digits" >&2; exit 1; }
  printf '%s\n' "$digest"
}

macos_arm=$(sha256 aarch64-apple-darwin)
macos_intel=$(sha256 x86_64-apple-darwin)
linux_arm=$(sha256 aarch64-unknown-linux-musl)
linux_intel=$(sha256 x86_64-unknown-linux-musl)
download="https://github.com/martinfrancois/seizurecheck/releases/download/v$version"

cat <<FORMULA
# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "$download/seizurecheck-$version-aarch64-apple-darwin.tar.gz"
      sha256 "$macos_arm"
    end
    on_intel do
      url "$download/seizurecheck-$version-x86_64-apple-darwin.tar.gz"
      sha256 "$macos_intel"
    end
  end

  on_linux do
    on_arm do
      url "$download/seizurecheck-$version-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$download/seizurecheck-$version-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "seizurecheck"
    # The licences and notices of seizurecheck, FFmpeg, dav1d, zlib and the Rust crates in the
    # program, and the FFmpeg patches and build information, which travel with the program.
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY.txt", "README.txt", "ffmpeg"
  end

  test do
    assert_equal "seizurecheck #{version}\\n", shell_output("#{bin}/seizurecheck --version")
  end
end
FORMULA

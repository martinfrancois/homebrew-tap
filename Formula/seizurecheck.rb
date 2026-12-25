# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.6.0/seizurecheck-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "994ab5e46130737205ec10fb2e599d525ca19553811e44f5318fd55f6eb6dfc7"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.6.0/seizurecheck-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "f4ab20b6a40e918abc3c7fb33f262a0cffed30e023a6ed9f023e5ae15e401d23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.6.0/seizurecheck-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b5092c903e694c8407ed0a5621a1edd65f3dc5b5ee110194ff78509baef81c87"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.6.0/seizurecheck-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f3e37981cf6b02f22e1c62cbfe6e256fdc842b7e3116d135706a9613f91b1eb"
    end
  end

  def install
    bin.install "seizurecheck"
    # The licences and notices of seizurecheck, FFmpeg, dav1d, zlib and the Rust crates in the
    # program, and the FFmpeg patches and build information, which travel with the program.
    doc.install "LICENSE", "NOTICE", "THIRD-PARTY.txt", "README.txt", "ffmpeg"
  end

  test do
    assert_equal "seizurecheck #{version}\n", shell_output("#{bin}/seizurecheck --version")
  end
end

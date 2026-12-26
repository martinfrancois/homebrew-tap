# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.0/seizurecheck-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "d20df46d329fffba8e88af738cfb1b1f0541efcb088e29638965ba24cc68104c"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.0/seizurecheck-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d76620c15939c1848f946b64e9c4b7269a53df1860705deb54b73885f4991ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.0/seizurecheck-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2294d8e421da4b7048d584e92c2731af316a0dfbc7b14709702c6dc1c37c38de"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.0/seizurecheck-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7964a7ebccb05aa485bc95cb77dbe5d04838f72a2100e41b559c3f0db7e3f0d"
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

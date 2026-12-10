# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.0/seizurecheck-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "923d3712b725bec540c7c579e81a845b90cb3b3760842ad0e8b20f09ae2c476b"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.0/seizurecheck-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a2354b505768d641caef36691451d6c09c49e19f0c3b88fbd852ece24d4a0fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.0/seizurecheck-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c5a99bf5de9268d70ae6057674ce313ac6233d6664d44af2cf8741deac385e6"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.0/seizurecheck-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0abe132fa33e3644a1bba11c12da6c341dbd763b28e17aa61f774bd1b47e043c"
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

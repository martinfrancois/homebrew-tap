# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.1/seizurecheck-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "113f9f24e4b43e7e57396299605c0c2e7bf94ae6e293a9026bed52e8ac88baf2"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.1/seizurecheck-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "603187a8dc3931c65f68d1fd6a459fd552aaa96561f18e1dca17d6d4d4b95669"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.1/seizurecheck-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f239c053fd9d2c39d9da003119d13a6d85882b77c3fb317e66aecbfbc0738bb2"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.2.1/seizurecheck-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "770c51262d1e2da9b6449d80ff0c4f59db5c8aea58dc9c653911cfb4be09f621"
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

# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.1/seizurecheck-1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "9489011556a0a5c0b52a56852e36be0874475a7b93a882cdc0e9bf551110f70c"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.1/seizurecheck-1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "2587dea14dd84aa4c26ae8a8bb038bad7763b3ddf9cf972ea75b50ca988e9121"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.1/seizurecheck-1.0.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c524a9e86a93d1e6e5e1fc941c20d765f7e9395ed33c35ca636637d6a55310a"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.1/seizurecheck-1.0.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b7cd8f9a0d883aa9ab43bd0382a03c28c8d0b868e1d4665041c7423190820229"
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

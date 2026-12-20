# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.3.0/seizurecheck-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "0fc1fa9c78290b350cd98f0f8ba0224eccf628240976f4f47557535eccb98b92"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.3.0/seizurecheck-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "04687076f7914dc0d4a2a24e4dc8f7633d95b45f873fe53855a384add95ee043"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.3.0/seizurecheck-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "efc59f57f8bd7522ee0604e030af636dea541ea3805219d41c4be265e06437df"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.3.0/seizurecheck-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c951d5cc6bab729161476701a3867a62f4b60c0df227f8abb0f7640c9fad03a3"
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

# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.1.0/seizurecheck-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "688ae0307f97ccb27aea59f6ae66962f339277a2e15aad5801bbc89c707bf79b"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.1.0/seizurecheck-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c8cebe8a517f68d40e4a328c22790d4e6a40e4ea894fe5c9f161dc1c6fe73f54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.1.0/seizurecheck-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e295fc117370c6fee3734f4e3f38b0bad794176241a40d000dbec0db8cf0f173"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.1.0/seizurecheck-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e4910b61f927eb35e9b72352bcac9902a31fa4afaa329d9d4bcb399f46e262c5"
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

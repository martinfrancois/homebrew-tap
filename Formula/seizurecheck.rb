# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.4.0/seizurecheck-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "54efe20952d5bb3fbfeb3665c465a5af4cc3767e2c6662c40d93c290a9713abe"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.4.0/seizurecheck-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "e0c96c788fa7b09b57c0fcbb6bff6b27438720d4ea5181a76eb2cca75407f63c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.4.0/seizurecheck-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6c5bd01990d334c2fc48df353302f527e2cc614e120b0a53eba3fab1be92a77"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.4.0/seizurecheck-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2768cf3d7b9c6706486fece3db629fc99d146bb98930cf4829ff0893109ed634"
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

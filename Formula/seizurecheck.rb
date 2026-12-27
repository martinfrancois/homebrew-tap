# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.1/seizurecheck-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "63920da40dcba93548a524617a4b3e87f854018652a8c78e3d26d0572b0141d4"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.1/seizurecheck-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "2263479a50e7503f4629f7a2d03d535cf23a1c8315b9ec6ca6c0cda6bc95e9e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.1/seizurecheck-0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5739db58cec8dbab4ddc1e109da665a611560274b4fd28bc7c808333c90c6088"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v0.7.1/seizurecheck-0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2dfb04caf4b5c93e4583253ca7be8f0d78193ade6ad31685f5e1fa26db0bbf6a"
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

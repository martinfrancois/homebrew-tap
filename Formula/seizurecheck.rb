# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.2/seizurecheck-1.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "ae83dd9fa7e0d5061d48540919d8219364d1fac120db01701bb383c9958dcaf7"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.2/seizurecheck-1.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "6fd83db912b7ba52733f8fae030c28a557abce8acec31f685e08c6f9b0dfefee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.2/seizurecheck-1.0.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "656083e7651bda7d0db9cb17c42193716e2b1e4461b0fc448591fb2773080582"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.2/seizurecheck-1.0.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "198685e48fde04ed9c6c8ccf630acf6cb829ff0f3530a4d07dfd67f1f1db84a8"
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

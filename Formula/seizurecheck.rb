# Written by .github/scripts/write-formula.sh from the release's checksums.txt; the workflow
# "Update the formula" rewrites it for each new release.
class Seizurecheck < Formula
  desc "Find flashes in videos that can trigger seizures"
  homepage "https://github.com/martinfrancois/seizurecheck"
  license all_of: ["Apache-2.0", "BSD-3-Clause", "LGPL-2.1-or-later"]

  on_macos do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.0/seizurecheck-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "d31f6654629cbdd499c4198b687aab33e7aeed81a5c122fe73f625d4f8d5e502"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.0/seizurecheck-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "03decae1bcccb3b8e431f8951835c9d9a448e1c53483d35d50dc31b166574fa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.0/seizurecheck-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b16095b5b3aaa31f700edb17efacb4c1f4806db9c9b25166cf1f04b156839896"
    end
    on_intel do
      url "https://github.com/martinfrancois/seizurecheck/releases/download/v1.0.0/seizurecheck-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "11e72e4f8a625690c22f4c7ab764a582b2d31863d0cf187d9aba881c69de8581"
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

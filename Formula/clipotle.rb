# Homebrew formula for clipotle (https://github.com/claudioc/clipotle).
# Installs precompiled release binaries and wraps macOS builds with ffmpeg-full on PATH.
class Clipotle < Formula
  desc "Declarative CLI video assembler powered by FFmpeg"
  homepage "https://github.com/claudioc/clipotle"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/claudioc/clipotle/releases/download/v#{version}/clipotle-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fd2d3d2463111e7dd45852986bf3e936e533a0b102fc635c1817a0fd395cfce5"
    end

    depends_on "ffmpeg-full"
  end

  on_linux do
    on_intel do
      url "https://github.com/claudioc/clipotle/releases/download/v#{version}/clipotle-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f832282975b29cbbe8ded921a235f65d355df0b2aeb3f1a397bc75929b83828"
    end

    depends_on "ffmpeg"
    depends_on "fontconfig"
  end

  def install
    if OS.mac?
      libexec.install "clipotle"
      (bin/"clipotle").write_env_script libexec/"clipotle", PATH: "#{Formula["ffmpeg-full"].opt_bin}:$PATH"
    else
      bin.install "clipotle"
    end
  end

  test do
    assert_match "clipotle #{version}", shell_output("#{bin}/clipotle --version")
  end
end

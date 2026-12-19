# Homebrew formula for clipotle (https://github.com/claudioc/clipotle).
# Installs precompiled release binaries and wraps macOS builds with ffmpeg-full on PATH.
class Clipotle < Formula
  desc "Declarative CLI video assembler powered by FFmpeg"
  homepage "https://github.com/claudioc/clipotle"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/claudioc/clipotle/releases/download/v#{version}/clipotle-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "863bb9bd86be56aa4904721b105eeab272d554f06a30d076f8f16cd20f830370"
    end

    depends_on "ffmpeg-full"
  end

  on_linux do
    on_intel do
      url "https://github.com/claudioc/clipotle/releases/download/v#{version}/clipotle-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a52f4af6619297fcba35ebe33ba7a941c83c5477b6528893fd5b3be8e56a744"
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

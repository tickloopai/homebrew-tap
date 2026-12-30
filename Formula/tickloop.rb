# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.21"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.21/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "a715a8d4184c86f1a396f6e207db5a6b482b80cd32596b9cd2cbdbbc3e32ba8d"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.21/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d7ca881c35875d80acf4dafba6ca80452cba7b7c27d81a10a1601d825672f72d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.21/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f044a0549439650ca56a01c606250364605fa1ab8214d401abb49c15e4fa3c8d"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.21/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "747ab1bda4a13216d61f35924bd4e24f8fdeb7780f83b5aaa7965879b36e434f"
    end
  end

  def install
    bin.install "tickloop", "tickhost"
    bin.install_symlink "tickloop" => "tl"
  end

  test do
    assert_match(/^Usage: tickloop /, shell_output("#{bin}/tickloop --help"))
    assert_match(/^Usage: tickloop /, shell_output("#{bin}/tl --help"))
    assert_match(/^Usage: tickhost /, shell_output("#{bin}/tickhost --help"))
  end
end

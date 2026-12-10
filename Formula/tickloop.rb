# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.86"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.86/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "fdac1f1456814f7d8fab4a08a5699872d6657a0cb20a02992cab0c5bbdaf926b"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.86/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "ba2cf5bd8209bf8023c852d5198f932f5f38e0ecda26706cd73babe49e811460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.86/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa7eedc8851e013a9d79bd6a5ac4291a2e2fd8628a3fc19cd31f8a542feea50e"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.86/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b846c79b0b68e79f4c5d726f93d654dcc06cb599f3ac3609d13822372389217a"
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

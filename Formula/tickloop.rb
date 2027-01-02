# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.24"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.24/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "1084da268aad312a6b8af3de73433f5abb6aa8ccd70bca8604b0e071112cea99"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.24/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "3971a63714e62f9df7ed597ac95c35d228e66e1a85722c48dfe7f19cfba87313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.24/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c28b664275390fd4281b7f2bdda2db5cf31489c69f7ac76ccbb4d44158d306e0"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.24/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0cc867ecbd85e1a4e6a805b6b7db10ed1c777e1169efa68a77b393d5055ab98d"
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

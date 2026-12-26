# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.15"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.15/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "9c96f244e6ce1602aa80f5aa9dd36e8d5b44acfeaf293d16d9b128e53d05d2bc"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.15/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "2b724ec738b3b3bbb220d25772a91dfd96192e8a92371e6f6168e6c7e73fb53e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.15/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5da73d72ddd8cb1079ed68b39c01dd25cd21ab64810c9a481a10a2f9bf2effd"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.15/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6c27a31bd66b54c3fc6185f9d63c5f7286f8870ae3f5e551960c8933c624ff6"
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

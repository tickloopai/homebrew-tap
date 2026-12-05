# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.80"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.80/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "6786af9587657e18fd9459d88ccb6f3f43f0a00f9d4c0d0b9a77cf2c1fea9f9d"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.80/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d56faa303e4cfc2a9e5844595114f3edb59b83da9b148b4cc9b24dd33d7e2fd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.80/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b949d15cf437c9996672a12d985492d8f60a3507cc0d052572d11ceaa90c23a1"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.80/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3bde082f423c14121d43a3c0b67b24a6b0b0f605a8adf71381453b55e5b7e4db"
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

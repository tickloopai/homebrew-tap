# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.4/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "488a96a2b167de81f5381a48b3e703e1f231445febe6666f00ae7a212f88e522"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.4/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "0a22d4cb800d0dd5dbc2603d7a42cea536b654757d5ecf96694032407b2a2154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.4/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b83eb6539ab0a62db53001e457b770379baa028fcfa46557e34d64be78a7a44"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.4/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20ac90961d036134cf54132e7af0385e388dd3901bf416c9b7710f86a73b4bf1"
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

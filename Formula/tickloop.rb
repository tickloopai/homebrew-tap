# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.7"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.7/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "bb6315c59e61b4699c5ce5b5f80d3924eea8b6e5d9d140a2fc562ea622701d08"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.7/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "193a54cf4c1f3a2d89ef097b5db78294b503678a0c67088df5f88d786ab9bbdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.7/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3dc624063570405d0aa29bfdb3b9ad850d14b1fd1d840acdb17990160606ff5"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.7/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e64f53bcd7e9b9173aa6520bf4d44e8389f4c12c5a0d87153958b923fabc76c"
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

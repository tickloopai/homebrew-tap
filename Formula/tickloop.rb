# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.1/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "d26685478465d2082f364c3e2d9c69db05d082823ff4199b2aa4d81970cdf371"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.1/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "8b3ef61c3df949e21a59ea998dd21875715fa7fc1ffb1c82eaca2facc7795ea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.1/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8ac278f3c3ffacdfb0cd41d5181996439944065e087dca275b2476af3e68ece7"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.1/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63278411857f2407bd1601c7fd21bdf17dcbf01a8a1fa460ac487c5c1458af72"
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

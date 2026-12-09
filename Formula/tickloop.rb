# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.85"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.85/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "8ec7b5461f5fd00da1d09fc8789bffb9c55831a4a9eccacd32158094e11c8d46"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.85/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "dce94a252b093b03873e6ba1ac507918a6aec7907bf1213cc1d3baeb2b53eccc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.85/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0a129615a83773cdf8b16f472310bbdac4283b0006ce08fa9e4894553ca4c54"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.85/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a39cb2a17fa68f9a9a1bf5e46acd0102f9ed3c60a359bbc7dd2f8d925378b48"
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

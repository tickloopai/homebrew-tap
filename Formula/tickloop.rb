# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.5"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.5/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "5885c9c25e4cac09640d15ea5cdf963e18f9182281f7f4cd725d2edaf951b47a"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.5/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "2c7fa8f9980a890486d90ff738d45efce84522269bed7d6f7562d1656b97e34e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.5/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43b0d4f1ced23ad27dc2dea0738dc9bcb4398dc34b408ae6cc83f39cab29f9e6"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.5/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe9d9fcb57a367a36c192775584fc2b18e95da90acb4db3c8f9740babc1a5f6f"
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

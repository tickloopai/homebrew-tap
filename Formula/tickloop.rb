# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.10"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.10/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "78bb578357714eccb9d47ec7eb7c898c2c61d906cde760d15898e206263f1088"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.10/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "9eb3c287e3378d447bd750e14edea163a298bcf36096dfb1c771afb1856cf9d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.10/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3c097772c8129efeeac0031204848f04c778a36f75e4363ff34cb5b36493f010"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.10/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d6d69c5e868a8106d037e4f0f0a15772f23ff6312b382425411614962caf1c3"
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

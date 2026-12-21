# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.8"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.8/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "175bf45887fb0b29862d72ccace7dec9bce8e482d28a8fa0e1a13535a4eee594"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.8/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "ae2b6f73fa076f175229b133a2471c54de732e03621c9940f7cc79b3fae5647d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.8/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7e09d340a7361cdafbdc034801c614814e6f455d2c98cc402b0acf370bc3f8b4"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.8/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a81e2de0f27a00da684035ec189c4b4f7526d677edcd86673cf58814a7f43913"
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

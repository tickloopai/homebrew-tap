# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.78"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.78/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "25d05096aa3e17988b751030b544bcbf8604de5c1f69ada9c5146f9d7a40eded"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.78/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "1c12a162b16a89a4320d6ee2650cc6eacc2d6b5885fc7068d76a0ecdcd3020df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.78/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1931ba51c9d5e9d55ded7a0abe21f0625d25e550a36208a9196f81af75fe2db"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.78/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f3331a4dd21dcb15cd1e132fb01762d53613d7549896dd5913ebe155af821e1"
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

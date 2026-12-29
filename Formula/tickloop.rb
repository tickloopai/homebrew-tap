# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.19"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.19/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "5b3ab7240d4e4c61dc9a0c05dd9a7bd58273aaeb442bf644fe6fce0d07eea7aa"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.19/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "47b0a3bc2665e22cc3716223ce553a5518abdfb70fb9833e074d37117fc9d268"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.19/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "15447e92d676d566e2d29fd87570b191fae4219e2ec5659fb6b7827c99792ccc"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.19/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d72214ae8cfeb011c9ab8d180e89cbd01177b56291f1cea0559c86aa39f2578"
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

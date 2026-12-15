# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.2/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "712677f1c193021019434b39584e28f22019ec1c27890eb71ab55fce1c5b3fc1"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.2/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "fc4941528c920c0943f278ecec23c375eb888d175ed7a9f76e86b3cdf58d761a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.2/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9fefacd2ae9005c6333db5f3ba4c74a03af90f5c245c9608ceeaa17e35adeadb"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.2/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de274ebc5b104bfd41a3fab7c8cc1a4fb4bebec88ef49986ac4668be71e7ca10"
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

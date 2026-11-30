# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.79"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.79/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "cf61bcba985568b5c16e2deac60732898e2b4b233b0bad94e620e2328ec3214f"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.79/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "6c6abac328308422e6238eda7a15406c144ebf1e4ecc9d1d12683117f2ceaeb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.79/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "41fec8046619e22468f5f6965183a3021e71a35a573f8c75fe9d74417ac0ddf8"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.79/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df753a41e32ddb055bff3231b6951994ab5a54cf5eb9d2b6e7034aade7714c74"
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

# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.3/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "ef3bbdaaa0b6a4b814cb8ff03f5a345b942e03dc41df223c6d144f068160f044"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.3/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "02c338145856ceb80c2df209e83fed7cf540d09332cab2198f89cfe6363d0a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.3/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "abcaa63bd1b07069868127da27c925564971717b2f9d82be463a04043194b2a1"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.3/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da9d927468ef8dcbf835818349e0c9013087d470d4f54543973a66de4d156c39"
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

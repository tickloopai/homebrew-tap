# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.87"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.87/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "80ac7f6e954a9bb7e5ee65dc22ccc3c45e96541bf767169bc5ddb2257f18d70a"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.87/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d7b5d772f39c6c47b8710399b9b2bec4a4ebc39f0c64a899ae1a4105537a55ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.87/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7fc09beba3f89e45f65d1ac33809142ae3d9dcbb0b9daaa0aa3bed675c3e038a"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.87/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5dba9047e2225617e4ee16efa91fbb33dd2716392487a82620e875204dd0bf4b"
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

# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.17"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.17/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "75727bc80d5caf7039ea7ebc32559db75d8d89866eec8d5b1022040402d7a374"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.17/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "85bbc88f5a09c0e67d7db952ffc3987b35c0626f7c45d5a6e72e82d31f686055"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.17/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23d1626b97a0c81f252f98fbfd831dbb478f48160448a251163a43547a045dcc"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.17/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf2499f7a5899df52bd00749386a62607a4365a41ff2d5a9f4198c82d2b60b43"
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

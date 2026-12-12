# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.88"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.88/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "da9078e52bbbd803a1961e6edd0758f66ffd0f9af7edead53e8b27a1506f5bd7"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.88/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "bed73723b3d4dc595eed138e58178afc1cc8f8570bff9f43926c6f617cd74a6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.88/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "27ed4ccc3c2e70ef4f7b6f5136026f0fe13a545051587ebac486eb2b2f98a7f3"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.88/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8747429821720240bf3aa6f378579cf4dc8dc26f0ed9a7005f9123657ab5e309"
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

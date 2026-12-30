# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.22"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.22/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "1f0954593a87b04cd126f22b0c206be20c0469840d653de5f191c8102fd32e68"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.22/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "3b93a8834ce886e26953d507a70d931cab85fafd90d4ad22d65137a7ccabec41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.22/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85a2f157b4e013255a8a87da12d4f26c03a6c23027565d8adcbae87a0fc0a282"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.22/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "761b61e191c8b7e24aa9c90a1efcdba30491b566a49f74a43c599e84d493d3ba"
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

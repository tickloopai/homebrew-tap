# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.83"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.83/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "d6cae9ed406cabcca2c3006a5ad6df36c189336a82a73ded5c3b109971c3b7ae"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.83/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "a206a92f7562ace6172d5d88fda7556559ca058bd5c531815326ee1ed49be0d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.83/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d1ea9d323bd87e09e5f5abdf2e9d931a8bc71c94de1a4c89c8786e1f04110906"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.83/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "380129c259f08bcf15c0bbcfe14b0a0e5cc103b401c026617e77035824e9ccc7"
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

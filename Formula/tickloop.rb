# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.20"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.20/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "e049c8f1051c4d43864feb6739116ec36425e349733f6f63dfbecb5da30c93a4"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.20/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d40174d9980613c2256da371c27de57d6ec66be05fcaa272e39bcb8d1d4647da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.20/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f93959e1da5228ddf82e2c229a91ce956a04ee830f24231eac13ec8ab06eb436"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.20/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c945508f604128cd15617d414fe155c961f97f9ae8704f48ec18a0c6e7a71043"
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

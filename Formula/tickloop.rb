# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.14"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.14/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "f4072ad173aa5ecc7dee3d040e4c9c4893ade241dcec941ac26e8c8c0116a64f"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.14/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "dcad170fd53d5ae05669c232816962031d450cb1238c358c9eb7fb91737743b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.14/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c78a11c93a4f2ac50ab62aec7ed5f55c94f707b2193ef1622a6bd547cb8ece84"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.14/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b74758de4440262be0978c296abe295f32e9ce160d5ca611fc4a098d71ca5c1b"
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

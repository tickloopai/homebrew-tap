# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.23"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.23/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "ef4877b6322856bb88b679fee398b90035584d058614650dbd682815ea57ec14"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.23/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "c63256f491710bbe6802180a318c539ca5044cc1bf6ec4c6470daf4fc0708b60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.23/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "400c8592c652cd5b53b659e191e74e9a688143606ca9fdf28db9618d10fb7456"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.23/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2dfce34dfd6b1ac2880cce3d2a6241ff8aa1cb9ae393208aeff0bc386e24639f"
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

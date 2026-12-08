# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.84"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.84/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "260d95d28996d601190d340432b6cd2503f6d2f1d16ce2a32209fdd00eeb95f5"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.84/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "a053529e61bd7867604439079d0d0b90b415ae79e164db6c6add6cdc093d6c77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.84/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "52494ecbcb46ea7f82e621d5811c40d3688ce92370d6420635a30bb7fcce9881"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.84/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa134fe438376783f9a2e9db1ad8fb8f546c8dda32f1abeb0e2ad28b1a41e22c"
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

# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.0/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "5c5a18a672589d37ed4fbaafd0041309ab0a06d0a4f708292968bb591ecbfbd7"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.0/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "901df0a39bf95290669d69392b3f21307824bf6e25e77b5f6cdb28d45075c89e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.0/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64d269d45429455bd97ae8a56f0963e31abddb01849434982f71b431de8b71aa"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.0/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71ee04298c29c3f2fde0541d054ece0f7fea2570cd8183b2b148a47149d6604d"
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

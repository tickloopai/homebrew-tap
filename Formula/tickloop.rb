# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.13"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.13/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "fef7ee05f8be6ff329a21be8b9000906ebcbeb573c30e299aeb74e73d214e219"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.13/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "0d022a49048fb0ee916250267de4c71d168f6d252804a7e5d45e6c62fc66df82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.13/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "461023cdc10a926a83876dd30effe211d451464ee707385756e44045c9b5ba14"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.13/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10389bea2330e671f44739a81030ab23e12c63ddcf86a31a45a11179f46daa72"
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

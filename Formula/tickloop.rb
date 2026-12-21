# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.3.6"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.6/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "b9ac38e14ab31ffba20d5d01bb579fa40c59235b1b392c2df119051d6d058a2f"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.6/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d9973966b4e09bb73f44656ff8c486cd94681db61f3a61e7c281a95cc59d9548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.6/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a17eaba54ed02853291bfda5706cea8dcdbfb1850557d6709f44537f23f595b"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.3.6/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8fd4d1a77629475f9726a42e4b95d4c5837c1143e33e1706646d7a460b236921"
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

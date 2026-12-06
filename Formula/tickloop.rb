# frozen_string_literal: true

# Rendered by .github/workflows/release.yml into tickloopai/homebrew-tap; edit the template here.
class Tickloop < Formula
  desc "Terminal AI agent for code and office work, driven by live Ticks"
  homepage "https://tickloop.ai"
  version "0.2.82"

  on_macos do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.82/tickloop-aarch64-apple-darwin.tar.gz"
      sha256 "23b600696970deef406095b2dfb80f7ffbf2b3fb949c615367f1a6a280ca1fd8"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.82/tickloop-x86_64-apple-darwin.tar.gz"
      sha256 "d3ca6cd177ba5dc2ad0306793237aa3d0c214b8a762706ca3e96941a595249c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.82/tickloop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "40a0987f9ee83a317be0d7dbcc18eea42108cfb8dc51c6214b8ed964ee585956"
    end
    on_intel do
      url "https://github.com/tickloopai/homebrew-tap/releases/download/v0.2.82/tickloop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd0305b111521b93e460e19414daa36f05ba75547c1511840cbd2c2be696e693"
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

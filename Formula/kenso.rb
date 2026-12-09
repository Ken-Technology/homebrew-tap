# kenso 0.1.252, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.252"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.252/kenso-0.1.252-darwin-arm64.tar.gz"
      sha256 "09e12fdcdc19e591873d7bc7c82d2abcafa3a2c8a4092fd7010ef29abd2f4a46"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.252/kenso-0.1.252-darwin-x64.tar.gz"
      sha256 "bd57d75474f3773813913397e85ecaee48153257f5d3f3ef6548cb12ab57c42c"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.252/kenso-0.1.252-linux-arm64.tar.gz"
      sha256 "6c2913f6d3edf43de0f7ad4baa2c3fdb3a31d332b03f0e5894c9a355a9cd0e80"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.252/kenso-0.1.252-linux-x64.tar.gz"
      sha256 "ddd84d453fc7dcd7e5ea3bb164bea23be7c2465ff8f4924afc8ec973692249f6"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kenso"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kenso --version").strip
  end
end

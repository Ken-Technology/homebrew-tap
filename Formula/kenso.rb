# kenso 0.1.334, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.334"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.334/kenso-0.1.334-darwin-arm64.tar.gz"
      sha256 "61ee7907b68f5544971dee4d0f2d26b10e848a96b4f77451557c7e310a8ab5d9"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.334/kenso-0.1.334-darwin-x64.tar.gz"
      sha256 "e14f61c6db8274d37f6892e62b20a9646753820a86af33d26e189ebbec7a8170"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.334/kenso-0.1.334-linux-arm64.tar.gz"
      sha256 "665c7d1129eeae5092d8f540e74817e14b1e77697b8299c0b08c0f690005d70b"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.334/kenso-0.1.334-linux-x64.tar.gz"
      sha256 "82585cd2c2661bee5edb39b3fd24eba125e208f4e076d43fcfc40a5bfdc6837e"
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

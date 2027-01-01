# kenso 0.1.430, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.430"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.430/kenso-0.1.430-darwin-arm64.tar.gz"
      sha256 "610b3c32da61133056a541c3c73f3b4c73356a5825745de7a6386bcd671c8888"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.430/kenso-0.1.430-darwin-x64.tar.gz"
      sha256 "7235b32331ed6a108e87783fca2ac547eccfe6de4a10ccdf415daaedaa1f1a0c"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.430/kenso-0.1.430-linux-arm64.tar.gz"
      sha256 "755e335a16d4a1747ab359aceac13b4bae2aeb68f719519b84f0c2e57a7f13fe"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.430/kenso-0.1.430-linux-x64.tar.gz"
      sha256 "ec06d6343cf9b7ec405c6f6ed6234f51071118ec37cb088befaa1098b8dfb070"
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

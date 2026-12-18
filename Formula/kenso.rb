# kenso 0.1.318, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.318"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.318/kenso-0.1.318-darwin-arm64.tar.gz"
      sha256 "b871233d33424573346b01f09dfc6b3c20026f365b5a375c33720df535003ae4"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.318/kenso-0.1.318-darwin-x64.tar.gz"
      sha256 "603dd7d857efb734942b65ea8de6a6810f1adeb8e07a5f4917385ae35712cbbb"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.318/kenso-0.1.318-linux-arm64.tar.gz"
      sha256 "e604c93d207f823197228f10766e7eae9a37172f708e9ef3bc7210e796cd8a49"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.318/kenso-0.1.318-linux-x64.tar.gz"
      sha256 "0342cd2a585d742f5292e8519881c253b10c14f6c6a4db342efd0eec5eb06fae"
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

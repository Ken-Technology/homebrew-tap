# kenso 0.1.225, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.225"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.225/kenso-0.1.225-darwin-arm64.tar.gz"
      sha256 "5155575a1d59a1b11d5eeb07cabe4592a63a703e9e5869b97d4ba9edb83e01dc"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.225/kenso-0.1.225-darwin-x64.tar.gz"
      sha256 "a9c76d573aef3271e8884e223c666e98686d043f7e99bd51b570d798df42c336"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.225/kenso-0.1.225-linux-arm64.tar.gz"
      sha256 "dc537ff26aacaa29583dd45373ecdca5770a809d3df41039e504fad626254359"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.225/kenso-0.1.225-linux-x64.tar.gz"
      sha256 "8d0e710888299db5648c43d522e63aee289fd9424ba9923a2c477985c6f5f135"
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

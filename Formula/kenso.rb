# kenso 0.1.360, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.360"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.360/kenso-0.1.360-darwin-arm64.tar.gz"
      sha256 "6698255d044d9eedd846aebe615dafa9e133f0094c1a8a5e90de263cbc23b824"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.360/kenso-0.1.360-darwin-x64.tar.gz"
      sha256 "08b51aaf820cce50679a30d797ee444d20690fea1e2f536bec723cb8d279d9ff"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.360/kenso-0.1.360-linux-arm64.tar.gz"
      sha256 "389e0887cd2c7a3587650275e019dc36166e5b0e1464fda84a05e006a3760578"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.360/kenso-0.1.360-linux-x64.tar.gz"
      sha256 "52be150c9072d1e5d1d649208091746c809f397d151742a7157aa338903c31cb"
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

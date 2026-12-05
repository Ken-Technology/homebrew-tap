# kenso 0.1.229, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.229"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.229/kenso-0.1.229-darwin-arm64.tar.gz"
      sha256 "e24bfcece58358845d96c7a00670b81904609b7e906a39d7c9f98961cc0a9d4a"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.229/kenso-0.1.229-darwin-x64.tar.gz"
      sha256 "ed5d3dc7789e8527d6b49ffa56f6f4d20cc52bd6a1f03596e757d7e056adb245"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.229/kenso-0.1.229-linux-arm64.tar.gz"
      sha256 "1f11db682dc330fb42bd8213acfc0722f1b3185e3443a7989c265d276cae0865"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.229/kenso-0.1.229-linux-x64.tar.gz"
      sha256 "ff12bd78c3e4b36a60f75c4e3c017b50e7ba43f23535a781c3303b4f80e1872e"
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

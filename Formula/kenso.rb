# kenso 0.1.299, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.299"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.299/kenso-0.1.299-darwin-arm64.tar.gz"
      sha256 "460474d870e0243a14d0a7b9b086799ad479151ffd3ca5c1c03732dc8d4d9cd3"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.299/kenso-0.1.299-darwin-x64.tar.gz"
      sha256 "91f45138bfd39495ab8e4edca442a2a1dac54b438d77d89fbf12714c000366d1"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.299/kenso-0.1.299-linux-arm64.tar.gz"
      sha256 "b90bd0a8ef86d8b0d3501b4a5fa8c21507279ec3c32bbea0f9166fa523907152"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.299/kenso-0.1.299-linux-x64.tar.gz"
      sha256 "37bc1045d5de0104cdc786a3dff4415e2a425675c630eebaa10562160ec75044"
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

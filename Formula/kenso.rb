# kenso 0.1.322, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.322"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.322/kenso-0.1.322-darwin-arm64.tar.gz"
      sha256 "7f95e6fe3522cfe9e4055f9ae65965d4e1aa16ec87e58ff9c38dbc3619cd9857"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.322/kenso-0.1.322-darwin-x64.tar.gz"
      sha256 "68421706c888d0667abb1db53a5a5ba9c807e9fec454ec88103fa5ab13eb77ec"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.322/kenso-0.1.322-linux-arm64.tar.gz"
      sha256 "17a9fd8ceebe94e877533a5b6c87eff476a908d74b7be7a5b830dc18e4f8784c"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.322/kenso-0.1.322-linux-x64.tar.gz"
      sha256 "13fde04b168df14751f241d124244fe2a35f469b98b710268a2d97145da4089a"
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

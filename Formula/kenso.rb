# kenso 0.1.410, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.410"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.410/kenso-0.1.410-darwin-arm64.tar.gz"
      sha256 "b901a23291b48d863b6d6bb0c9bf61b07edd1f03f8a780e16b64bff597cd635c"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.410/kenso-0.1.410-darwin-x64.tar.gz"
      sha256 "e13f6c0b49623883fae63d9d6e5d4030cadcba9c4a4c32f1efb321b4d989820b"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.410/kenso-0.1.410-linux-arm64.tar.gz"
      sha256 "2380184db973e6e01a8b5ed5b3ab9948f38ca8d4d997b96d10e2774f395af5e6"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.410/kenso-0.1.410-linux-x64.tar.gz"
      sha256 "660778faf48d189c7f0055295bcb78c141bd8ce9c3513a58d6f4903c00ef00d4"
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

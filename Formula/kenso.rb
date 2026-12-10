# kenso 0.1.268, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.268"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.268/kenso-0.1.268-darwin-arm64.tar.gz"
      sha256 "ba0fab71b1aa166169705e57c33f3bb2d519c36db3beea5884505790093f104b"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.268/kenso-0.1.268-darwin-x64.tar.gz"
      sha256 "1f10eb15dcc9c53e95000d60c9a120932ff15368bc8d5ac042e57438bad1efa4"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.268/kenso-0.1.268-linux-arm64.tar.gz"
      sha256 "f834346e73914f084f3200d2b6e6edcd64c03b820cbb914018c3b00825ca56f5"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.268/kenso-0.1.268-linux-x64.tar.gz"
      sha256 "ddf1e65a535af81b1f0a746dc425d1cf56814651d9fdc70470fe8d5194734a9b"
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

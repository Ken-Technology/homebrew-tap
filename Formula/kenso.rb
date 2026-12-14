# kenso 0.1.287, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.287"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.287/kenso-0.1.287-darwin-arm64.tar.gz"
      sha256 "028c1f3495522c883db53abd004203ca8277ae04ac729deb5c170011b9d44065"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.287/kenso-0.1.287-darwin-x64.tar.gz"
      sha256 "84c7a4bfe3b3779df4b4a5587282ce20f6d22bf984aebe0391443ff03241490a"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.287/kenso-0.1.287-linux-arm64.tar.gz"
      sha256 "8c1eb7c4e29be4bdef56dcc73ce7f2789c5e767cbff4a45ab5156fdada970bb9"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.287/kenso-0.1.287-linux-x64.tar.gz"
      sha256 "35839f6099db118e8cb1f9ae9015b8424cbdcbcd122eeff38dfdddd0f3e5ffa1"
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

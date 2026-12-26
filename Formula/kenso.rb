# kenso 0.1.366, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.366"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.366/kenso-0.1.366-darwin-arm64.tar.gz"
      sha256 "5278f23e766815c43d70693f2ddf2b8bfb47765c88f07e23d7e1426ecd4f42d1"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.366/kenso-0.1.366-darwin-x64.tar.gz"
      sha256 "cf7d0ba59e65c25cb868f5e21680aeffad272da667d301fb30177c9ec2f97b31"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.366/kenso-0.1.366-linux-arm64.tar.gz"
      sha256 "88dabfc59a4f7148c4e30cda599bfe35c54c545515df174f6c87c9a233cb07d1"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.366/kenso-0.1.366-linux-x64.tar.gz"
      sha256 "568b22b708c6166a63fb4ec1e929fa23dcfaae64ee3c4ea162eb644dce9d330f"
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

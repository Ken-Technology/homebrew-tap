# kenso 0.1.220, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.220"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.220/kenso-0.1.220-darwin-arm64.tar.gz"
      sha256 "21f9ab6378103ebfc4dcb07719c900562810e4e7c16faabf85c7513f7ae7407b"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.220/kenso-0.1.220-darwin-x64.tar.gz"
      sha256 "4a6ff73edde487d79e253f3dee50b93d688f320267ec7566410b0b344fd1598e"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.220/kenso-0.1.220-linux-arm64.tar.gz"
      sha256 "c0545dd5b7a9a921faf26afd92b1f39b01bb397616f2d209443ff883e5425d80"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.220/kenso-0.1.220-linux-x64.tar.gz"
      sha256 "c0f9b85080446d9316ba0f9d3c48440a5b4e8e923e82fb4187b352fc54dd12ec"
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

# kenso 0.1.415, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.415"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.415/kenso-0.1.415-darwin-arm64.tar.gz"
      sha256 "d788622410d22b82ac93a19b2e0b7562ee4a4ba8d26ab5426053a3b2db672326"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.415/kenso-0.1.415-darwin-x64.tar.gz"
      sha256 "28113500142c29668ea1bd7517656868db77ae874cda11c14302c5ceba13ae9a"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.415/kenso-0.1.415-linux-arm64.tar.gz"
      sha256 "856efc4f26505b9903552b054c146fe22c84253ea16b4db4c2f4e106c2d3d581"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.415/kenso-0.1.415-linux-x64.tar.gz"
      sha256 "d4603ec3576691a4db52435a1504955f72c62643475c98ed94372b38cf384cbb"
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

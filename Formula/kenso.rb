# kenso 0.1.328, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.328"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.328/kenso-0.1.328-darwin-arm64.tar.gz"
      sha256 "68e540969ba4857e702197ef038218c80cc1dc616a429a490e77a6ee07b5b45e"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.328/kenso-0.1.328-darwin-x64.tar.gz"
      sha256 "b9d89f89b1e0e7154beaa38e3e2394e00775ae38e674fcbaa4a32ab0657787b5"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.328/kenso-0.1.328-linux-arm64.tar.gz"
      sha256 "40c57525f1fb6a5c521f0e8d9dfa1c6f4c7243b6e21a683503be8eb938a27755"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.328/kenso-0.1.328-linux-x64.tar.gz"
      sha256 "6ebdba5ec602cc8972f3f34f363c1bc97c6fe36501883f227f7ef8c2303ea075"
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

# kenso 0.1.224, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.224"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.224/kenso-0.1.224-darwin-arm64.tar.gz"
      sha256 "b2f055eaeae3dab8389dc0d374323b35fb14dc425ecff90529e0833b176409cb"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.224/kenso-0.1.224-darwin-x64.tar.gz"
      sha256 "2089a88f7e67d7b15c5e4ffd46376bff824841412c06261084e8d3885b68b6c2"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.224/kenso-0.1.224-linux-arm64.tar.gz"
      sha256 "a4f560423aeac9f4377ce4f7ca8a259d0f0c3561c8a15082c913e192a704afdc"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.224/kenso-0.1.224-linux-x64.tar.gz"
      sha256 "464c84f0cdc3ab3b1c714e5a51a636719a10d7e9d5c68e1b1fdf6d0aada6b4ee"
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

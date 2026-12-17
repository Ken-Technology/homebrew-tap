# kenso 0.1.306, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.306"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.306/kenso-0.1.306-darwin-arm64.tar.gz"
      sha256 "a9f9cb3915006e9de705078edac01f4d0da768213aaf018f8f4a4ab51a5ad980"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.306/kenso-0.1.306-darwin-x64.tar.gz"
      sha256 "af9708735c7c736e0fdd9351f3a56148d0efeae138243250efeed7288a0a3f18"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.306/kenso-0.1.306-linux-arm64.tar.gz"
      sha256 "161258f22ce92652473a2d6c5df0bc86ae028100b394ff590722dc67e35495a5"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.306/kenso-0.1.306-linux-x64.tar.gz"
      sha256 "e31b3b243f7bf282f234716a6b7d3f8c85706945a2111d89e432f155ccb1466f"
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

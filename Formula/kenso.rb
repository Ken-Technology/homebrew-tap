# kenso 0.1.283, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.283"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.283/kenso-0.1.283-darwin-arm64.tar.gz"
      sha256 "375549cb815d6a128e55229886780895b41d90837b0a85f8f3fadc45ac0fdff3"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.283/kenso-0.1.283-darwin-x64.tar.gz"
      sha256 "71259722aceb62388440179aa8746445ca5a09cf63da8edcc4fa63005cb22863"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.283/kenso-0.1.283-linux-arm64.tar.gz"
      sha256 "284afe50fcf80732c121937a0142384c37a7685a746e815fd13c2b800ea16e49"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.283/kenso-0.1.283-linux-x64.tar.gz"
      sha256 "9751845accddc3b532018cd2a9072d59f3a00dcbd953e7d04114ba6ae06b6129"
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

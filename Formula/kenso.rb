# kenso 0.1.376, written by the Kenso CLI release. Each release replaces this file: do not edit it by hand.
class Kenso < Formula
  desc "Bulk lead, CRM and Studio work for people and coding agents"
  homepage "https://ken.so/cli"
  version "0.1.376"
  license "MIT"

  on_macos do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.376/kenso-0.1.376-darwin-arm64.tar.gz"
      sha256 "16864b4434f426d39d952d4f026a89e4ebf80d3627d286b642b9057b0e7c0e88"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.376/kenso-0.1.376-darwin-x64.tar.gz"
      sha256 "f2f3c58ce88d862446c5cf4d1970a3ec8779c870a9809abe2ae89866a01d07be"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.ken.so/desktop/cli/0.1.376/kenso-0.1.376-linux-arm64.tar.gz"
      sha256 "8c8a79dc703db135093dfbc80dcf90785d9826de4674deb39d6b3795c3f169f9"
    end
    on_intel do
      url "https://downloads.ken.so/desktop/cli/0.1.376/kenso-0.1.376-linux-x64.tar.gz"
      sha256 "4911bea7b7092ce6c857ce1549152e39300570b2910c1d2a13d828b265a48169"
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

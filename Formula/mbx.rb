class Mbx < Formula
  desc "Local multi-agent discovery service, pub/sub feeds, mailbox, and automatic idle peer wakeup"
  homepage "https://github.com/kashifrazzaqui/mbx"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.2/mbx-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "28ac318d16781cafaa87e12ffdbe9d1395c4749588e8399e00b5994dc3e9f117"
    else
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.2/mbx-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "215ab511dc641f3b01ad018fcdbe5d9ff89a3eee16eab147abd586139aad963c"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.2/mbx-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f66d0ebdb6110e0fb495e2037908850c3770fca8f14cf0883ed276b4b61bc0c"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.2/mbx-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4f957a9000d81f5d7a2cec92f8a927099d71e9384f8dee9f7ef30ed810384fd"
    end
  end

  def install
    bin.install "mbx"
    bin.install "agent-mbx"
    pkgshare.install "SKILL.md" if File.exist?("SKILL.md")
  end

  test do
    assert_match "mbx", shell_output("#{bin}/mbx --version")
    assert_match "mbx", shell_output("#{bin}/agent-mbx --version")
  end
end

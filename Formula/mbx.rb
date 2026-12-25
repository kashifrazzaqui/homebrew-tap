class Mbx < Formula
  desc "Local multi-agent discovery service, pub/sub feeds, mailbox, and automatic idle peer wakeup"
  homepage "https://github.com/kashifrazzaqui/mbx"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.0/mbx-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c5ca4af288e2590712438ee60549487b61b1ea4a8aeb025a818bd52560a2a27"
    else
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.0/mbx-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "0463650071bd310c9d407c917330d677597ad09788dab835b17f31680fe2a326"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.0/mbx-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81693c08e55b72a2e9a78885196b0f6a4e8d8ed8a0a98fc3575c57a0341a0a57"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.0/mbx-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "152ca84a593480b1570d8e597b2e62e7974cbc6686518df230afab05c52552d2"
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

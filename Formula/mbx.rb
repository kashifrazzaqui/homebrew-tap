class Mbx < Formula
  desc "Local multi-agent discovery service, pub/sub feeds, mailbox, and automatic idle peer wakeup"
  homepage "https://github.com/kashifrazzaqui/mbx"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.1/mbx-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "86b1fc73f8f8362938a653030d607f7ad553b257b9261db60440c1caee1d2da1"
    else
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.1/mbx-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "1616f3b28f50dd7571204c8016aa94775ed932c372e23da538c0512440c6bb50"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.1/mbx-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5d15aaf24658d87b1893d3f4f173c1b24d4a844d21f5522b7960953cd9a4505"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/mbx/releases/download/v0.1.1/mbx-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f49ee7e8b8e2c53bbf80ba2e0241784e6de6e819525d45bd803f108344bfa325"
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

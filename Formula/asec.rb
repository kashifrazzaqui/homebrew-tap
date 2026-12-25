class Asec < Formula
  desc "Let AI coding agents use your API keys without ever seeing the raw values"
  homepage "https://github.com/kashifrazzaqui/asec"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.2.0/asec-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "546869b5d41e3efa722782d1d366534165e3976b46173537c2a2d6daa0cc6cfe"
    else
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.2.0/asec-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "c876675afde94e29c77ad622d85899a87422bcd1dcc621f1942e33c1ea5849ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.2.0/asec-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ac34b8f786d5f4cffd3844754f629f3d4cc2326b9c6ccf9a2185ae16c9648f5"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.2.0/asec-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0ed440a1c50a72224266861ce5da0f07fca8dfa8d2b6d2a17291df1c71f9962"
    end
  end

  def install
    bin.install "asec"
    bin.install "agent-secrets"
  end

  test do
    assert_match "asec", shell_output("#{bin}/asec --version")
    assert_match "asec", shell_output("#{bin}/agent-secrets --version")
  end
end

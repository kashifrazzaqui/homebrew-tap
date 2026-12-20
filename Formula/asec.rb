class Asec < Formula
  desc "Let AI coding agents use your API keys without ever seeing the raw values"
  homepage "https://github.com/kashifrazzaqui/asec"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.1.0/asec-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "35070fa7da1c59cf375dea66b722ce7e9f7bb64a17a8b8b6d05c011c22d83b71"
    else
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.1.0/asec-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b36a25fe81cb6421e5a598a062763580aab653ff7cd42caad427d85fe54f7404"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.1.0/asec-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3bab953773dd1c551cc728cf72331a4b7b4a6125a46dbbc6ec088bc431b3ff8"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/kashifrazzaqui/asec/releases/download/v0.1.0/asec-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e78404dca4dd639d6f859d2deeca5f78a24b197f7722255bc7fb38767463fc5"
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

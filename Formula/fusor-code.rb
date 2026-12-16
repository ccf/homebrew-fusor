class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.2.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  # Fusor 0.1.0 was the last version with an Intel macOS build. The arch requirement
  # refuses an Intel Mac before anything is downloaded. The URL stays outside on_arm
  # so the formula still loads there and Homebrew can show that refusal.
  on_macos do
    depends_on arch: :arm64
    url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "8df45a1976c53bd46351d21ba6225c9186dc6dbcac59b6470cfceaa5d3883bbc"
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57dd3168f35f877a68123b838e67dfa71e4abe3fb81aba6c7097f9ec76401ed2"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7302d403660c05354bd08fca1891acbaa755f7bf581ef03b4a4376b6760c99fb"
    end
  end

  def install
    bin.install "fusor"
    doc.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "fusor #{version} ", shell_output("#{bin}/fusor --version")
  end
end

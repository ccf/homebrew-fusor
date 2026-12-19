class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.4.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  # Fusor 0.1.0 was the last version with an Intel macOS build. The arch requirement
  # refuses an Intel Mac before anything is downloaded. The URL stays outside on_arm
  # so the formula still loads there and Homebrew can show that refusal.
  on_macos do
    depends_on arch: :arm64
    url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "09687b2457772b322555ad920f54ed8e615b21d5e9335588f2b17291b655b844"
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9039bcdab071caf14d81d2fb3bffea9f746a3749ee88eb2ef79e5aea3c5cc56"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d667674d956a384216e6ffa9bbcbf0cadd05fb31ce47bc055fffae330cfcf181"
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

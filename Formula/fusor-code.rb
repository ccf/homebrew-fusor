class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.3.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  # Fusor 0.1.0 was the last version with an Intel macOS build. The arch requirement
  # refuses an Intel Mac before anything is downloaded. The URL stays outside on_arm
  # so the formula still loads there and Homebrew can show that refusal.
  on_macos do
    depends_on arch: :arm64
    url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "90be004ea1ef45053643945fc15e89fd5b0214002a0327f55357ead9f80ae3ce"
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fa981e6cbfcf4db4e29196e11ab72019cd4432d189f03a6aa893e1870d6b632"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d75c4d9660e6ff6b9eb6b6400c587fd940835d0d58a47c302e24ad03946a6bfd"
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

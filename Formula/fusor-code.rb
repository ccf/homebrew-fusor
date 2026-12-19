class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.5.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  # Fusor 0.1.0 was the last version with an Intel macOS build. The arch requirement
  # refuses an Intel Mac before anything is downloaded. The URL stays outside on_arm
  # so the formula still loads there and Homebrew can show that refusal.
  on_macos do
    depends_on arch: :arm64
    url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "2355a664ba0fb30630c664385ef6cf271e85461fb01b9f74a010f1207f660f67"
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37a30da134407c0593da9da8802543f8824a52386fa532e378c008a68a8bd459"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23c82c6694d9571626431c0682b8926dc559f2396c435f1a0b06c540c53a7b25"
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

class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.1.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1d2b13abd7b4fb33ff01ff53592e09cfa32ebfdd009ac42292e25a71f6916e54"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "376dabe8e1165a81e4f972b5252f6c0faf14228c6bb806f7679111ff25fedb70"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f83afc3ea33b85a45a4a7462ecfae39c69076bb3ff4f9bf9fa046729d879c499"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c69dcabd1a39fa2eaaaa8766b4ab83b61900651ca822bb683a8c96d4b767f948"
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

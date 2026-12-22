class FusorCode < Formula
  desc "Terminal coding agent that delegates work to other models"
  homepage "https://github.com/ccf/fusor-code"
  version "0.7.0"
  license "Apache-2.0"

  release = "https://github.com/ccf/fusor-code/releases/download/v#{version}"

  # Fusor 0.1.0 was the last version with an Intel macOS build. The arch requirement
  # refuses an Intel Mac before anything is downloaded. The URL stays outside on_arm
  # so the formula still loads there and Homebrew can show that refusal.
  on_macos do
    depends_on arch: :arm64
    url "#{release}/fusor-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "1f247b5fd45bbff9b569d57090ac31207dbc522285058ee297cdcf6beb058237"
  end

  on_linux do
    on_arm do
      url "#{release}/fusor-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdb3f41a27514b2d10914ff5171ac89cf284e21d8a7504082312366e3cad7629"
    end
    on_intel do
      url "#{release}/fusor-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72a23e9f671577ab31b55dca6da3fa1bd8a3d4f734e89c4331b70d238f7355f6"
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

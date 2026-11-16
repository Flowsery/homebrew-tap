class Flowsery < Formula
  desc "Privacy-first web analytics and session issues from your terminal"
  homepage "https://flowsery.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.0/flowsery_0.3.0_darwin_arm64.tar.gz"
      sha256 "86fd0117b4c4521fbc654655d2ade344f73c3a80eb9fb221c89f13555202909a"
    end
    on_intel do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.0/flowsery_0.3.0_darwin_x64.tar.gz"
      sha256 "e0d28774e80cca5ce98cde187038666c8cc03f214cb57813ae50a7c3e78fbf0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.0/flowsery_0.3.0_linux_arm64.tar.gz"
      sha256 "4fc4ff1c839f229c9241539a6de84fb15a77d2f31e6b5c93a3416164db43115c"
    end
    on_intel do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.0/flowsery_0.3.0_linux_x64.tar.gz"
      sha256 "fef9b1b77289bb1ea324a2b833f23ba75f10c61fe5990c5aabf7b1e3bf253ed3"
    end
  end

  def install
    bin.install "flowsery"
    bin.install_symlink bin/"flowsery" => "fsy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flowsery --version")
    assert_match "flowsery", shell_output("#{bin}/fsy --help")
  end
end

class Flowsery < Formula
  desc "Privacy-first web analytics and session issues from your terminal"
  homepage "https://flowsery.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.1/flowsery_0.3.1_darwin_arm64.tar.gz"
      sha256 "dc1b64941263c23916cb8c4e83e5065cbb4d8314f988e3b1ac61d0d72a657dbf"
    end
    on_intel do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.1/flowsery_0.3.1_darwin_x64.tar.gz"
      sha256 "c01700ebd225c7071d4df8f2fa176b00f04486274e125f3fc6e1170421bdaf9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.1/flowsery_0.3.1_linux_arm64.tar.gz"
      sha256 "ed765ccf84ae16414cb9b8a2632db9d69e3ef53e77d0d42c4e0984260e3f392a"
    end
    on_intel do
      url "https://github.com/Flowsery/flowsery-cli/releases/download/v0.3.1/flowsery_0.3.1_linux_x64.tar.gz"
      sha256 "c67303fb12b37d21ffd4f59c471db2c7c67118878cf025e42bbe57d486b26d3a"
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

class NavalCli < Formula
  desc "Display Naval Ravikant's wisdom with ASCII art in your terminal"
  homepage "https://github.com/wimpywarlord/naval-cli"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.1/naval-cli_1.0.1_Darwin_arm64.tar.gz"
      sha256 "ef73b7aed78d50b86c6ce267dc7e0553fb10025c92055ce57ee6560907a8fa8e"
    else
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.1/naval-cli_1.0.1_Darwin_x86_64.tar.gz"
      sha256 "df8d62c7d06a962001082e401d7c918c54e10e1756b8b985c6e0007f7cd21b38"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.1/naval-cli_1.0.1_Linux_arm64.tar.gz"
      sha256 "11b20331d34a66c77d9dbeb00bf19aca76b5975dd47911a671bee8821e66f462"
    else
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.1/naval-cli_1.0.1_Linux_x86_64.tar.gz"
      sha256 "0296e2580cdafc6b166454f138b83d1a17b2e2c121dd1530f79ad80e99363269"
    end
  end

  def install
    bin.install "naval-cli"
  end

  test do
    assert_match "naval-cli v#{version}", shell_output("#{bin}/naval-cli --version")
  end
end
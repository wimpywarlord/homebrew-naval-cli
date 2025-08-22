class NavalCli < Formula
  desc "Display Naval Ravikant's wisdom with ASCII art in your terminal"
  homepage "https://github.com/wimpywarlord/naval-cli"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.0/naval-cli_1.0.0_Darwin_arm64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    else
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.0/naval-cli_1.0.0_Darwin_x86_64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.0/naval-cli_1.0.0_Linux_arm64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    else
      url "https://github.com/wimpywarlord/naval-cli/releases/download/v1.0.0/naval-cli_1.0.0_Linux_x86_64.tar.gz"
      sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
    end
  end

  def install
    bin.install "naval-cli"
  end

  test do
    assert_match "naval-cli v#{version}", shell_output("#{bin}/naval-cli --version")
  end
end

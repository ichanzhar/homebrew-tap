# Written by scripts/update.sh. Edit the script, not this file.
class Adf < Formula
  desc "AI friendy Read, search and write Jira and Confluence Cloud cli"
  homepage "https://github.com/ichanzhar/adf-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ichanzhar/adf-cli/releases/download/v0.1.0/adf-v0.1.0-macos-arm64.tar.gz"
      sha256 "cf554502db22db3379bdbccbdf9c8b24502d9919b4f0480d58af164e959d7807"
    end
    on_intel do
      url "https://github.com/ichanzhar/adf-cli/releases/download/v0.1.0/adf-v0.1.0-macos-x64.tar.gz"
      sha256 "802bbe18080446c9fc968ad5c939a1516fa22845321c68bbe6b95574ad8a1eb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ichanzhar/adf-cli/releases/download/v0.1.0/adf-v0.1.0-linux-arm64.tar.gz"
      sha256 "98e0ce168aaedac339dfb5638c246c8862556078443d6e6395b962e7b796ed84"
    end
    on_intel do
      url "https://github.com/ichanzhar/adf-cli/releases/download/v0.1.0/adf-v0.1.0-linux-x64.tar.gz"
      sha256 "f35a482e0df9ccb51b0105b30657ca4baf871c00777d8ccad94a17760a550ee8"
    end
  end

  def install
    bin.install "adf"
  end

  def caveats
    <<~EOS
      Set up your tokens:
        adf configure
      Add the Claude Code skill:
        adf skill install
      After an upgrade, refresh it with:
        adf skill install --force
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adf version")
  end
end

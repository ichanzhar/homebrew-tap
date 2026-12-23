#!/usr/bin/env bash
# Write Formula/adf.rb for a published adf-cli release.
# Usage: scripts/update.sh 0.1.0
set -euo pipefail

repo="ichanzhar/adf-cli"
v="${1:-}"
v="${v#v}"
[[ "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "usage: $0 0.1.0" >&2; exit 1; }

cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

gh release download "v$v" --repo "$repo" --pattern 'adf-*.tar.gz' --dir "$tmp"

sha() {
  local file="$tmp/adf-v$v-$1.tar.gz"
  # Stop unless this file was built by the release workflow from this tag.
  gh attestation verify "$file" --repo "$repo" \
    --signer-workflow "$repo/.github/workflows/release.yml" \
    --source-ref "refs/tags/v$v" >&2 || return 1
  shasum -a 256 "$file" | cut -d' ' -f1
}

mac_arm="$(sha macos-arm64)"
mac_x64="$(sha macos-x64)"
linux_arm="$(sha linux-arm64)"
linux_x64="$(sha linux-x64)"
base="https://github.com/$repo/releases/download/v$v/adf-v$v"

mkdir -p Formula
cat > Formula/adf.rb <<RUBY
# Written by scripts/update.sh. Edit the script, not this file.
class Adf < Formula
  desc "Read, search and write Jira and Confluence Cloud from the terminal"
  homepage "https://github.com/$repo"
  license "MIT"

  on_macos do
    on_arm do
      url "$base-macos-arm64.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base-macos-x64.tar.gz"
      sha256 "$mac_x64"
    end
  end

  on_linux do
    on_arm do
      url "$base-linux-arm64.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base-linux-x64.tar.gz"
      sha256 "$linux_x64"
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
RUBY
echo "Formula/adf.rb is now at $v"

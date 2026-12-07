# typed: strict
# frozen_string_literal: true

# Public Homebrew formula mirrored to arafayrs95/homebrew-tap.
# Users install with:
#
#   brew install arafayrs95/tap/quill
#
# Keep the four versioned URLs and sha256 values synchronized after every release.
class Quill < Formula
  desc "Terminal-native Markdown prompt workspace for Claude and OpenAI"
  homepage "https://quillterminal.app"
  license :cannot_represent # proprietary — see LICENSE

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.quillterminal.app/releases/v1.0.2/quill-v1.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "7aebd267f598a874e670179929bf977d488ad6b5dbee08d6817f4b32649a699f"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.2/quill-v1.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "73259e8b2d1040668dd99a3ef5cd88a6023b500d7a3a51799341bd91e76b61ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.quillterminal.app/releases/v1.0.2/quill-v1.0.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d34579469bbdb8177d3a035aa0ba3d909fe9044f09834f8c5b4f080ab9ec7f4a"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.2/quill-v1.0.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e9b18a320a216e8877fe0c09830a36fb18e90633ab0c4f570bfdf66485d7b45"
    end
  end

  def install
    bin.install "quill"
  end

  test do
    assert_match "quill #{version}", shell_output("#{bin}/quill --version")
  end
end

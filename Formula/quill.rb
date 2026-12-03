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
      url "https://downloads.quillterminal.app/releases/v1.0.1/quill-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "40db9d4ae32223613a94ffc6d4fdfe1060a1974a0e6651ab16eb4dd87ed67a28"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.1/quill-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "2979dc7449770a56b57a86b68eda8525b7725d23dde0fdfb0649532f53af85bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.quillterminal.app/releases/v1.0.1/quill-v1.0.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dba7234c9bffc9420eb60f2141c9ea3be85eafa75388159ff0cf7bae967bea97"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.1/quill-v1.0.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b405a03a3123d8b416c088741099f60e2ac79af3ec741500ff014a4b6869a516"
    end
  end

  def install
    bin.install "quill"
  end

  test do
    assert_match "quill #{version}", shell_output("#{bin}/quill --version")
  end
end

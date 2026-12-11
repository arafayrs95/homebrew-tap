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
      url "https://downloads.quillterminal.app/releases/v1.0.3/quill-v1.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "00b30c7651f18f391d07bb59c0d41eb4c55d5c77cf138b2f1746cfab015b026c"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.3/quill-v1.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "800e74d729d561aa78a397a811bff52257da6380f13aebacd801d0249680c810"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.quillterminal.app/releases/v1.0.3/quill-v1.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc45f81924e49ab1dc88426266272e8573a5b681baada3dba044cbf2562bd9b8"
    else
      url "https://downloads.quillterminal.app/releases/v1.0.3/quill-v1.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f42a728bc836f8041d2eb895385f3f6ba9f69016eaec9c94dd29c686f18c6e29"
    end
  end

  def install
    bin.install "quill"
  end

  test do
    assert_match "quill #{version}", shell_output("#{bin}/quill --version")
  end
end

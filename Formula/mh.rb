class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.24/mh_0.0.24_darwin_arm64.tar.gz"
      sha256 "a089696b109f18830bf848620ec919169aa087112ee09b8647cce2dff9d8272d"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.24/mh_0.0.24_darwin_amd64.tar.gz"
      sha256 "f75761fdf01ea9d6635c7c833a80189560f2670f5a676e6f09f56c2497bb49e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.24/mh_0.0.24_linux_arm64.tar.gz"
      sha256 "92a5907ba240397414736f3a323014ba13fd871824ba988c69ca5e151708f4b8"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.24/mh_0.0.24_linux_amd64.tar.gz"
      sha256 "73a0ddf8b0775cb740228c68e06a67b3a116789aa85750812cecc062e41c3411"
    end
  end

  def install
    bin.install "mh" => "mh"
    generate_completions_from_executable(bin/"mh", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mh version")
  end
end

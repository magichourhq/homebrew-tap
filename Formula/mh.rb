class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.30/mh_0.0.30_darwin_arm64.tar.gz"
      sha256 "024d52a73398d2a4aee22d78f40ab58d1c225f121947be5a0ff6ccf58d2e0f89"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.30/mh_0.0.30_darwin_amd64.tar.gz"
      sha256 "9b905e427bfded2241dab1e85e24d01f53e87178b7d8f8bffbbe74788abf94d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.30/mh_0.0.30_linux_arm64.tar.gz"
      sha256 "18c62c886d4aaf284bbe054466eebf4fa5ce25c72098c77ae01e0e821c797c64"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.30/mh_0.0.30_linux_amd64.tar.gz"
      sha256 "3b2a54f21771872df9206b4195f0ddf594a4056ab2ef81cfe034fc0bb4d0e332"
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

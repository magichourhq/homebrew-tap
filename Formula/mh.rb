class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.25/mh_0.0.25_darwin_arm64.tar.gz"
      sha256 "6d65dae9b5620aae6e5782f01ddc4a7875bcb3e785799d3762feb7b36e36d158"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.25/mh_0.0.25_darwin_amd64.tar.gz"
      sha256 "88e1314ea4c2aaf9336cd3d35d0b59de7ed7c7f4cf7401a85192ea7e272c2c54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.25/mh_0.0.25_linux_arm64.tar.gz"
      sha256 "be526d911868d86e5aa6090276cf3bd8d1669c27331343c494dcd8f9eea014ac"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.25/mh_0.0.25_linux_amd64.tar.gz"
      sha256 "7aa4b67ecf8fd8bdace6d349da85605aa4ac485b419349819487093d11567682"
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

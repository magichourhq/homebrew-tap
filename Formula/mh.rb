class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.16/mh_0.0.16_darwin_arm64.tar.gz"
      sha256 "efe6356246585fa6230b56f4405a33f83212e710517e0d60d12a4c51963b9b07"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.16/mh_0.0.16_darwin_amd64.tar.gz"
      sha256 "17a521fba55efec98860a52485e0d72166f1b1ca8caf5073b99fdcebc998e245"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.16/mh_0.0.16_linux_arm64.tar.gz"
      sha256 "c2186278fa199f0a433378c8aec06741f10a097ed4b0f753fe7631340165163f"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.16/mh_0.0.16_linux_amd64.tar.gz"
      sha256 "4130131c622776e2bb4f206eafb3d34af4f37a824d93e953baf3adc26ad280f2"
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

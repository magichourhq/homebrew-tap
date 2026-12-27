class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.27/mh_0.0.27_darwin_arm64.tar.gz"
      sha256 "a1cb0b489a6d2c4927f2312a403980790a7b22a5228751ffb217d665537b0b8d"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.27/mh_0.0.27_darwin_amd64.tar.gz"
      sha256 "a456fce1b410e5cd3f26a7ba2afdea934dad576b76173272d0c0938b2407618a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.27/mh_0.0.27_linux_arm64.tar.gz"
      sha256 "6b6ce11868044cdad801e8417c12f8aa49593eb967399943b744db81915d090d"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.27/mh_0.0.27_linux_amd64.tar.gz"
      sha256 "8b421d5901d3339bf766850a57f634bfd0949a56dfc1cae77a811e082b8f989e"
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

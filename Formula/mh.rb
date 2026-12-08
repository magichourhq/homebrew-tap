class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.20/mh_0.0.20_darwin_arm64.tar.gz"
      sha256 "fce3a9f0a8e8c5ce21b5e0242b0aa36a6734e12149048131a4dbd940b1feef48"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.20/mh_0.0.20_darwin_amd64.tar.gz"
      sha256 "31b4b718a6717e9fe7d127d5a1a62a5b2ce79655a6e824510d6f2c3cc3285663"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.20/mh_0.0.20_linux_arm64.tar.gz"
      sha256 "909d7de2a41ff6afc6988f320b255c79a0a0d1099a3f8aa08a18c252400f6570"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.20/mh_0.0.20_linux_amd64.tar.gz"
      sha256 "5319737ce0be88d6cd4d3d78d4c04601486e72a67b49034d825528396312bf42"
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

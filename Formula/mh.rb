class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.21/mh_0.0.21_darwin_arm64.tar.gz"
      sha256 "27ac6c7555561a53f667eff252e562ccc2efbfb49f0562479b02583696f1fe51"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.21/mh_0.0.21_darwin_amd64.tar.gz"
      sha256 "612ab24f092275052289b1f8ef83ba064b16367164ee4a2e4dd9abb24a9490f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.21/mh_0.0.21_linux_arm64.tar.gz"
      sha256 "7147a755d45b2ea81675bd3407443ca0688a8154aa900264c9c58cf6e40c74d8"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.21/mh_0.0.21_linux_amd64.tar.gz"
      sha256 "a45d0187828b64673ecbd3b73c7b32c3df911c8dbb3f258e6c7d4dedbab886b5"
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

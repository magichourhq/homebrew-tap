class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.26/mh_0.0.26_darwin_arm64.tar.gz"
      sha256 "ceb2c747b95312d7a9257261223dcfceae12931c38293560085c8d0bfe131476"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.26/mh_0.0.26_darwin_amd64.tar.gz"
      sha256 "d8a34c23095eeb79ba0d6d75ec15eba87ff0e49767c9b319b0b0babd11360724"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.26/mh_0.0.26_linux_arm64.tar.gz"
      sha256 "343076f01bbfeb9c97a3ab8b55b3a64cb51e5b321a5cdceb8ad483e2fa94c1ef"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.26/mh_0.0.26_linux_amd64.tar.gz"
      sha256 "5a7b4837c418b7ae45926684935ced96e14da177bf536edb1cfaf254f4ccef7c"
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

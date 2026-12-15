class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.23/mh_0.0.23_darwin_arm64.tar.gz"
      sha256 "db1f74f76fccb93b968624842ad35c98baaae496d5b32e9676f8a83de6e63c82"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.23/mh_0.0.23_darwin_amd64.tar.gz"
      sha256 "a143d462a71e5c4d7a39f68c34e3795896a647d58e1b9b3b1361c327867771f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.23/mh_0.0.23_linux_arm64.tar.gz"
      sha256 "310d3e2ceb00f80321f3c85e260aeaddaef0abce8697e508c1226dfbdf4290b5"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.23/mh_0.0.23_linux_amd64.tar.gz"
      sha256 "fa7fc000f1a38155fbf77826b19ee5df250e9fa8b762738096c87e09654f3658"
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

class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.22/mh_0.0.22_darwin_arm64.tar.gz"
      sha256 "bd1ae9d3e58c13bc1926ba0b9e226f4697cfb622901cfbbdd95fc581723e0675"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.22/mh_0.0.22_darwin_amd64.tar.gz"
      sha256 "d815180e03e4084c247394a54e6a5028455c9b358f5c516c30f6b04462182fe3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.22/mh_0.0.22_linux_arm64.tar.gz"
      sha256 "72ad898972f9537adc309bddf29c4d78b1dca6468be2991f72c1af5b00487ccd"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.22/mh_0.0.22_linux_amd64.tar.gz"
      sha256 "e03b09c0eb4688d12c806892a7b0919681bc6e91429aef3753255c8fd2e05f1d"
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

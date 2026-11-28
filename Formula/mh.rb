class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.15/mh_0.0.15_darwin_arm64.tar.gz"
      sha256 "b641d0c9ddb4659b40ec675d5e12238becefab7a5f2173bd07f18bb07a0bb0ba"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.15/mh_0.0.15_darwin_amd64.tar.gz"
      sha256 "985291443d6dbe294689b5d240eb1604635e4283b56787ba1592203c4887b14c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.15/mh_0.0.15_linux_arm64.tar.gz"
      sha256 "7b1504b1375f945712c80189c978f2e8298c9c9f3ae3d4dfa21b3497c1ddd92b"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.15/mh_0.0.15_linux_amd64.tar.gz"
      sha256 "416d02290c651425ea4597923f426fad08be72df92f1e171ac6b643e24798c69"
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

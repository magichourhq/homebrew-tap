class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.28/mh_0.0.28_darwin_arm64.tar.gz"
      sha256 "d1aa4d9233194f048bcbbe05221560cceab27152db9c68ed4fbd926a58df6938"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.28/mh_0.0.28_darwin_amd64.tar.gz"
      sha256 "b53143df8b3747f893ca28bdbae83d21c30d26095d4561a259163ca3d0fe6170"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.28/mh_0.0.28_linux_arm64.tar.gz"
      sha256 "3217567e50ceeea52cb4c4c7a3193141652c46f01ef3556f6014a8d0f1581763"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.28/mh_0.0.28_linux_amd64.tar.gz"
      sha256 "856b61444132bed8276cace5c61f08be31659de74a909cc3302bc16da9eeef78"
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

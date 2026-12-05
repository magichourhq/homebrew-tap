class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.18/mh_0.0.18_darwin_arm64.tar.gz"
      sha256 "617828d4b04baec2808891f41788dd8be858a47e98742e4d129b5855d71c6ce2"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.18/mh_0.0.18_darwin_amd64.tar.gz"
      sha256 "d09e0fab184367ddfcd2f15237baafbfba2cbbf6db3abdbd148cd1ebbf36dc33"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.18/mh_0.0.18_linux_arm64.tar.gz"
      sha256 "4ea5797caf955135ef40d8b68247982c453787ccee188b6b15e94fb110f0d830"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.18/mh_0.0.18_linux_amd64.tar.gz"
      sha256 "fc03a459d07e4e5a10d231679cd1d25e7a98a7030d48178dd863087b4351a0af"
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

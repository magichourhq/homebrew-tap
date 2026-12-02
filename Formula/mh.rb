class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.17/mh_0.0.17_darwin_arm64.tar.gz"
      sha256 "d19fd2a4c5c7eea7da99e5af738ee165c7b5df84e8740bab44e1094997eb94fe"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.17/mh_0.0.17_darwin_amd64.tar.gz"
      sha256 "3d36d9e553f14844803bffd596e07f173743884776218ba761d5b2cc97561d09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.17/mh_0.0.17_linux_arm64.tar.gz"
      sha256 "9776f54ab9787a8a0ea2abc29d6d2f030e1aedef187b975a986acc7001b62713"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.17/mh_0.0.17_linux_amd64.tar.gz"
      sha256 "64ce766e024453cf4de844a45dd1aff87e8db313f47cec402d1c0b5c1c4dae00"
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

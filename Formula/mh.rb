class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.19/mh_0.0.19_darwin_arm64.tar.gz"
      sha256 "cd5f999a4b32b22e6449e647dc21665ac9ef195586fc34a1730fd5f5c6eb578e"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.19/mh_0.0.19_darwin_amd64.tar.gz"
      sha256 "4c26d280026939ce65166593bf43e92b4e8e89df0e3a37070b9999430b9fc4df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.19/mh_0.0.19_linux_arm64.tar.gz"
      sha256 "8408786731aa5d367430815f6ab6bfa7102980004beee260738224c03635e58b"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.19/mh_0.0.19_linux_amd64.tar.gz"
      sha256 "b6e7384f08add01065466a2063a145f61dbac5d6bb43b8f177e80fb1de3fd46a"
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

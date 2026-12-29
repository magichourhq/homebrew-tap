class Mh < Formula
  desc "Magic Hour command-line tool"
  homepage "https://github.com/magichourhq/magic-hour-cli"
  version "0.0.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.29/mh_0.0.29_darwin_arm64.tar.gz"
      sha256 "0ae807ea38194d7019ef452278862d060926af9d05b4e107998474927bb758e3"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.29/mh_0.0.29_darwin_amd64.tar.gz"
      sha256 "3499d4fff89c44f81db7c70ecccc084976ec4271dcef1680f6b8c0293f74379e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.29/mh_0.0.29_linux_arm64.tar.gz"
      sha256 "9eba497d73dd0f8fee4a9198a45db4f8f8003cdbd18bf38c127a577316759ee7"
    else
      url "https://github.com/magichourhq/magic-hour-cli/releases/download/v0.0.29/mh_0.0.29_linux_amd64.tar.gz"
      sha256 "7bade24a3d88cf4aca9673637d39afa89edc54d025b4934f5f972971dfcd3849"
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

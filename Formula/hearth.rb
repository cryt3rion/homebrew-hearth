class Hearth < Formula
  desc "Unified inventory of every CLI tool installed on your Mac"
  homepage "https://github.com/cryt3rion/hearth"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cryt3rion/hearth/releases/download/v#{version}/hearth-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_AARCH64_APPLE_DARWIN_SHA256"
    else
      url "https://github.com/cryt3rion/hearth/releases/download/v#{version}/hearth-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_X86_64_APPLE_DARWIN_SHA256"
    end
  end

  def install
    bin.install "hearth"
  end

  test do
    assert_match "hearth", shell_output("#{bin}/hearth --version")
  end
end

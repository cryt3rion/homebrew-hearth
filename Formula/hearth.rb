class Hearth < Formula
  desc "Unified inventory of every CLI tool installed on your Mac"
  homepage "https://github.com/cryt3rion/hearth"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/cryt3rion/hearth/releases/download/v#{version}/hearth-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "4721ce0b853e3885691f0d66e0bc0355f61a262c673a04740680e704ef49ef48"

  def install
    bin.install "hearth"
  end

  test do
    assert_match "hearth", shell_output("#{bin}/hearth --version")
  end
end

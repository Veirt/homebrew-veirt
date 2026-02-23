class Weathr < Formula
  desc "Terminal weather app with ASCII animations"
  homepage "https://github.com/Veirt/weathr"
  version "1.4.0"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-macos-amd64"
      sha256 "8ec3e555a04f0f43e572286f1f45da0066697e124bc9b548ae18e06d48984613"
    elsif Hardware::CPU.arm?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-macos-arm64"
      sha256 "b763f17b82d47bfe3cf5800b99bdd99268017b03bc4bc9f433ecd0feb6231aab"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-linux-amd64"
      sha256 "7b9761f2b97183e4ac546bbcda45719d63a05a95aed84d996580b6975ba26213"
    elsif Hardware::CPU.arm?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-linux-arm64"
      sha256 "5dd278402f513b6774b193fd6b5306cf768bcc00bc3e1e1bd4c7d4fc5ab6c15e"
    end
  end

  def install
    bin.install Dir["weathr-*"].first => "weathr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/weathr --version")
  end
end

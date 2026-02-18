class Weathr < Formula
  desc "Terminal weather app with ASCII animations"
  homepage "https://github.com/Veirt/weathr"
  version "1.3.0"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-macos-amd64"
      sha256 "96ebc44eade9e782da826a60d115b0fbfab3ff9800cb0313fe1373a0a6203c8b"
    elsif Hardware::CPU.arm?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-macos-arm64"
      sha256 "05fb9cc080744660d1b02233bd5c6235d5f5c7a92178c5bdd99460ff8d5539df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-linux-amd64"
      sha256 "a859d6e0969895abb89e736b398a07ee2df414df96228d5ac3b1754216bf0d00"
    elsif Hardware::CPU.arm?
      url "https://github.com/Veirt/weathr/releases/download/v#{version}/weathr-linux-arm64"
      sha256 "ed5da75b764d879750fc9b68e368cc21da8970e345642c5912e59a9d46d56189"
    end
  end

  def install
    bin.install Dir["weathr-*"].first => "weathr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/weathr --version")
  end
end

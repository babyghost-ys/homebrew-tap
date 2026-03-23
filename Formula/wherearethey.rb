class Wherearethey < Formula
  desc "Find where your CLI tools were installed from"
  homepage "https://github.com/babyghost-ys/wherearethey"
  version "0.1.1"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/babyghost-ys/wherearethey/releases/download/v0.1.1/wherearethey-aarch64-apple-darwin.tar.gz"
      sha256 "4a6b1ff8742c12b71f73032809788df819caddb91df1724b6a891a225f884a38"
    elsif Hardware::CPU.intel?
      url "https://github.com/babyghost-ys/wherearethey/releases/download/v0.1.1/wherearethey-x86_64-apple-darwin.tar.gz"
      sha256 "4ba28f0ead85835b21578d125d6447e970ed157304ae6cac246dcc2b9b6c5d5a"
    end
  end

  def install
    bin.install "wherearethey"
  end

  test do
    assert_match "wherearethey", shell_output("#{bin}/wherearethey --version")
  end
end

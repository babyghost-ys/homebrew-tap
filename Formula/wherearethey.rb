class Wherearethey < Formula
  desc "Find where your CLI tools were installed from"
  homepage "https://github.com/babyghost-ys/wherearethey"
  version "0.1.0"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/babyghost-ys/wherearethey/releases/download/v0.1.0/wherearethey-aarch64-apple-darwin.tar.gz"
      sha256 "7d4dd39104c0504e534ece2fe90f07862450fc78f7acf82725ade03b1e3befe9"
    elsif Hardware::CPU.intel?
      url "https://github.com/babyghost-ys/wherearethey/releases/download/v0.1.0/wherearethey-x86_64-apple-darwin.tar.gz"
      sha256 "e0dfdaaa4dfedc768e71603deb1284219c7fc7a2353d3893262c7a4a273ea2de"
    end
  end

  def install
    bin.install "wherearethey"
  end

  test do
    assert_match "wherearethey", shell_output("#{bin}/wherearethey --version")
  end
end

class Dubetter < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/dubetter/"
  version "0.13.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/dubetter/releases/download/v#{version}/dubetter-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b69b78fa76be0a72890becd7a821d2cf6c16d878a12ee2af9af2d324a1c66d4a"
  else
    url "https://github.com/theolundqvist/dubetter/archive/42e2e4cd7b2ac3b27d3a226fbd543664b3357063.tar.gz"
    sha256 "7d5fb99c36e863890bc1067e80ea07d8d08fa310251ac96e101705cad9fce7cd"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dubetter"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_equal "dubetter #{version}", shell_output("#{bin}/dubetter --version").strip
    assert_match "--web", shell_output("#{bin}/dubetter --help")
  end
end

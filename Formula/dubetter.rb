class Dubetter < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/dubetter/"
  version "0.15.2"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/dubetter/releases/download/v#{version}/dubetter-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "2b6292c25b686bb52078be1052d4eb62ab07a94ef8cd2f35f8f31d1fbb2068cf"
  else
    url "https://github.com/theolundqvist/dubetter/archive/29bce111b4fd5a90f4d9f18967d9e82f673e23d3.tar.gz"
    sha256 "66d6593fd8ed189375a0411e76ee81d3487ded5caa4607245b914cd71601589e"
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

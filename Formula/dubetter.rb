class Dubetter < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/dubetter/"
  version "0.14.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/dubetter/releases/download/v#{version}/dubetter-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "3e19d61e818fad93f2ecc8c2888940d88a398c14bf1e459fc99dd02c9ddc6b9a"
  else
    url "https://github.com/theolundqvist/dubetter/archive/2ea8703b1822ea5859e28faf8672a25df521a046.tar.gz"
    sha256 "45fde8a2cc1dcef8fea282abdb0a8a885b3322f154fb368ed94a8a3cdfd0b3f6"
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

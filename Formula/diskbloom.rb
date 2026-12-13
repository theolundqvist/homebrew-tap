class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.3.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "d786f9c8a27c859d0863ef7d3da474b41ed7f7ae6981ce3818b1dcfe4768e700"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/085d10c121e63b42f5d36df502e4687a4f3265bc.tar.gz"
    sha256 "a3592e8b028b0479f5a34017793904bacaa028867c9a268a75a77635466ad207"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "diskbloom"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_equal "diskbloom #{version}", shell_output("#{bin}/diskbloom --version").strip
    assert_match "--web", shell_output("#{bin}/diskbloom --help")
  end
end

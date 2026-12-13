class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.7.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "5e95810edabebc5d8b1090774c2d425321cd340639930087c5fa1c8f8ce25670"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/e745dbf7360adc7ca43b0433307498edc27ee99f.tar.gz"
    sha256 "d3cdca8b8adcfa57bb92dd686aa9e546d3ba2c1a0141992dede985c00649ab48"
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

class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.4.2"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e703fc83e3864ce9307a0d1f193b02cea9e4efb52463a5a5372955c05963f922"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/89bbf7748cc9110a14389be715878d39888f1649.tar.gz"
    sha256 "35752c9be47d37abf364361a5f1aa20ff832ddeae6fb497348f12dbfb4915875"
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

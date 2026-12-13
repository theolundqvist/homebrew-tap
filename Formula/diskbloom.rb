class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.1.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e311d07a946a42b188b21c2a02c2bd9b608f3243e6e5945b998687e446ca96d3"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/1964550e65c96c0f4aa7dbc1783a10f4057e135f.tar.gz"
    sha256 "cacb12823f40f893e2138f08d898e4092ffdc0c8e5cead3496ecbd2af9f987ea"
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

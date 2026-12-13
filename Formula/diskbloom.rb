class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.4.4"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "798f6e60e995773be63425536139c712216ea68ac30420b2133f9c8c5385f098"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/ceb83fe655692e45430e70b1f78c0c1f508c724f.tar.gz"
    sha256 "534e2bdccc9c349c37767ba6955de0b6a3a08d2a813018a271a6e1a138c1de4e"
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

class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.8.1"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e41c6efd7fa8a375fab4ae15d90b050c042de9516ec11c4769d9a9f3f5fd2449"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/b458c166ea6e791b784141b867a6f90c21f5b118.tar.gz"
    sha256 "44771b27493a6323919d3f75c13f91cb580d33d50ccc7af9af6d103bdb1ed797"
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

class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.3.1"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e0769e7667ad9d4809437e4f5359af31cb8d9041bd8f15f1968d74ea4ad3b043"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/72a45b0fbcfc4997ef9dec0799f0bbe3b31ac878.tar.gz"
    sha256 "378723b189086b16a76dc430bf435ea7e9d928e0d2a2059bbc48d55ff07a268b"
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

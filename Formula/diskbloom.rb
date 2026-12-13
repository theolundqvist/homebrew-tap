class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.4.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "ed3541d5aec9f19c23df2973c3d2c57a478faba8d48954c442c5cc06e8c7c657"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/7f4cfb215f01222321ad43ef6b600e654b69347d.tar.gz"
    sha256 "3ae637563b1191a8cbfccfbd19460390acdcaa8a6f70de5737f37b56fc2e0f06"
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

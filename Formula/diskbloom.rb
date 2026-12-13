class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.4.3"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "d01faaceb5ccc25ca435c8028309e4745b6ebdd5d61a17f1f0cd2f9ddf5a8d03"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/f4c41eb2ac1c951391fda6af3205ff2cc42e23d6.tar.gz"
    sha256 "570371ba067a61184e4f7511eabfebfe67abe06cc188da3f3fdca6c70d4b54e2"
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

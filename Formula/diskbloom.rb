class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.4.1"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b463ce39ad67a190004e680a74c7fce5cffdad54b4159a87f8e2f0ff4f453ccc"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/5844faba3f913c49b29c6c4fc392cc9b3323f1c7.tar.gz"
    sha256 "55ba61f3545f17dff220242cc1d7d86e7bfb00c233c3706ed5052174d030d9aa"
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

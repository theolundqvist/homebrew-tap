class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "029c30d673274bff4ed46faf4be4eb3ccb6025f3c7209543ddc97ec3dfdcb8ff"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/5e942ba4418e6c984dbde7048ccc1939d3bb269c.tar.gz"
    sha256 "c55db5e1e02a2ecf8402112aca432842ea61a45a1d89c24cdce972ea0ec7dc0d"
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

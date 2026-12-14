class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.9.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e1732f2da06c0f784500a2457b1cbba509667e485df442770be279a077f015c8"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/5570ecdfd733cfda55a015cd15c4dea35a3a23b4.tar.gz"
    sha256 "ade52b7f673810748480e7fa87c090b625ef38ace17b771d4b361fa789e060e0"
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

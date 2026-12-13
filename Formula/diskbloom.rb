class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.5.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "1f57107c884aaf8aa6ee04ccb441f617665fc05bdb8a7447c8a586d86dd73026"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/24d65b931ac66b4cf1662028ac0c169047228872.tar.gz"
    sha256 "48c20e5be88203101678d7dc33175616108451ebd55f9f817b36c65fd052e64f"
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

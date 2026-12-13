class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.8.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "3769f316b41aefd8f4cad8423c34f0185cd5f159f65d0e55c38abf274569aab9"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/d18ae5fb8fc47032fe482ff5505515c77903c8eb.tar.gz"
    sha256 "4b0b55ab8cdd599d45599fa11165636e26ba298e6d1ab511529228d75e7fcab2"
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

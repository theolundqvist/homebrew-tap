class Diskbloom < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://github.com/theolundqvist/diskbloom"
  version "0.6.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/diskbloom/releases/download/v#{version}/diskbloom-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "f0923d3a07b13b6e194009b35a21ec1a76a53e85bc6ed42d90f37485ae817e14"
  else
    url "https://github.com/theolundqvist/diskbloom/archive/a6c113e85518e6302c5eff68fe585545014eecd5.tar.gz"
    sha256 "32fc748be93d9536750aff87b0880b0bad150acf88e695d0d9fb73e383ade5ef"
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

class Duburst < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/duburst/"
  version "0.12.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/duburst/releases/download/v#{version}/duburst-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "52c9ee14ee67758cc3ca82dd49934858d46e1f74249d40009d45d651b98f6d5e"
  else
    url "https://github.com/theolundqvist/duburst/archive/79ded3f13b4105532c92e512e4c3ea8d7fa607c1.tar.gz"
    sha256 "e67bd95e1fb96d4a9947effc631c12c6637fa351dfd38c9583963c1a5a14d52a"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "duburst"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_equal "duburst #{version}", shell_output("#{bin}/duburst --version").strip
    assert_match "--web", shell_output("#{bin}/duburst --help")
  end
end

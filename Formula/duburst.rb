class Duburst < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/duburst/"
  version "0.11.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/duburst/releases/download/v#{version}/duburst-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "dda182e03a9bb6958a7d478e3a376028a6e16a11f73b73b5c0077bcc11cd7592"
  else
    url "https://github.com/theolundqvist/duburst/archive/de02ec78affa0ec81a0385a1cab777251b21dac3.tar.gz"
    sha256 "466a63e061e3747e363ea3f3fe5cc6657a9da28354d7614c3058810dfe20a5b4"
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

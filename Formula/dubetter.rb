class Dubetter < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/dubetter/"
  version "0.15.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/dubetter/releases/download/v#{version}/dubetter-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "e47be0b74f65915cafb5638e6979583cd20a144f917d87059af733689af5f6b0"
  else
    url "https://github.com/theolundqvist/dubetter/archive/f30fd6344bd6f40a248ec5e060d698be3122fc11.tar.gz"
    sha256 "5ea4100ff604232f0b5cbe7ad0873c2bdd64386978f3cb30ddf6c4ffa615decd"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dubetter"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_equal "dubetter #{version}", shell_output("#{bin}/dubetter --version").strip
    assert_match "--web", shell_output("#{bin}/dubetter --help")
  end
end

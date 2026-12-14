class Duburst < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/duburst/"
  version "0.10.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/duburst/releases/download/v#{version}/duburst-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "55f4de817f40bd27c7d7c70c1cc67c07ec4728859626219b4a3e17546637c744"
  else
    url "https://github.com/theolundqvist/duburst/archive/1a96f68828837e91872cd941401a5d8dc7ed90c0.tar.gz"
    sha256 "6210ae72b3df42993eb4b27e7690bcb5bb8532b943690d2d5cc6e279dbf820e6"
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

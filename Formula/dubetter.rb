class Dubetter < Formula
  desc "Explore disk usage with a zoomable sunburst in your terminal or browser"
  homepage "https://theolundqvist.github.io/dubetter/"
  version "0.15.1"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/theolundqvist/dubetter/releases/download/v#{version}/dubetter-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "103966415ddd835caa12c24ecffb9ddd7d12dd95e976155f93295cf08a320637"
  else
    url "https://github.com/theolundqvist/dubetter/archive/ff901a70c67c885298a31f74e05a0727b209168c.tar.gz"
    sha256 "e860d85fb31c79a6a8a6272656269403561579b8476d006bed37a7b7fd1e0710"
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

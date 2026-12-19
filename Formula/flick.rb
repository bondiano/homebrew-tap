class Flick < Formula
  desc "Compiler and toolchain for the Flick language"
  homepage "https://flick-lang.dev/"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.4.0/flick-aarch64-apple-darwin.tar.gz"
      sha256 "84f67679bdb0bcd497c241d40f253d60e7fa977a625f371e0729aaec80f2902b"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.4.0/flick-x86_64-apple-darwin.tar.gz"
      sha256 "a5d4cb71298f84c563025c778112d922a71d66a04ef127826e8ea80663513334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.4.0/flick-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "60e462cb8cce9cc99f360089877c63506df3cf88edc72c875977fcc2fed66963"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.4.0/flick-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf62a0669cd9956ebf79b3e58458fdb7e80ef22107d2aee30d566e5c537037a6"
    end
  end

  def install
    bin.install "flick", "flick-vm"
    pkgshare.install "seed" if File.directory?("seed")
  end

  def caveats
    "Flick projects also need Node.js 24.18 or later and pnpm."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flick --version")
    assert_match version.to_s, shell_output("#{bin}/flick-vm --version")
  end
end

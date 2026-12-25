class Flick < Formula
  desc "Compiler and toolchain for the Flick language"
  homepage "https://flick-lang.dev/"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.5.0/flick-aarch64-apple-darwin.tar.gz"
      sha256 "5a532235504e74458d3ac075f39bf74d4f392bbfef4be5be2b446e8f36cc1e88"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.5.0/flick-x86_64-apple-darwin.tar.gz"
      sha256 "64b75b51f0d9c8d5bdff95f76dc92d09b9183c7313ea004cdd43a8d5c8787899"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.5.0/flick-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "559391a0b2fbc4c09e0f49b9b7c9ed20d28eae64318f0b46eb45f280bf407421"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.5.0/flick-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0f8fdd4bc069e4faea9fd132f8a73c51140e0fe52515f68d436dc0417166697"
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

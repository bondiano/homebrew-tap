class Flick < Formula
  desc "Compiler and toolchain for the Flick language"
  homepage "https://flick-lang.dev/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.3.0/flick-aarch64-apple-darwin.tar.gz"
      sha256 "5c1c10f002b77f28f29d7f358a6682544b25a4e641ac3fcc2ffb9cb99db49089"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.3.0/flick-x86_64-apple-darwin.tar.gz"
      sha256 "a40754984da641e0b6d9e9772892acde9bdcf43e2f10b0194bfe390077e1fb81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.3.0/flick-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be860c0a7eb95377144fc314396c98b711c0366fcb48d55e0a7093da1a4db870"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.3.0/flick-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "792ea1b3e95563455786c201201a3131fe146dfc44c90918880b1910bf27cbad"
    end
  end

  def install
    bin.install "flick", "flick-vm"
  end

  def caveats
    "Flick projects also need Node.js 24.18 or later and pnpm."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flick --version")
    assert_match version.to_s, shell_output("#{bin}/flick-vm --version")
  end
end

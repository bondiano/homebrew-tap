class Flick < Formula
  desc "Compiler and toolchain for the Flick language"
  homepage "https://bondiano.github.io/flick-lang/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.2.0/flick-aarch64-apple-darwin.tar.gz"
      sha256 "0c95aba099b9e63cb9148a21747abe464f415cfdea04708bf8a33699dd19879c"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.2.0/flick-x86_64-apple-darwin.tar.gz"
      sha256 "d255bc8e78a5496a5e3d208dcf97a878c73944115688c9b96268bdab5e2b1464"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.2.0/flick-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88180753cb0c3d9a8b7f217d69f40a711494ff1d7f8d9b6c587c077117bac340"
    end
    on_intel do
      url "https://github.com/bondiano/flick-lang/releases/download/v0.2.0/flick-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eff78dba807070292b8a28d6722369e8a50f428c46734d70a803810a8ae91126"
    end
  end

  def install
    bin.install "flick"
  end

  def caveats
    "Flick projects also need Node.js 24.18 or later and pnpm."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flick --version")
  end
end

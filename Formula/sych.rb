class Sych < Formula
  desc "Deterministic AI code reviewer with verified evidence and coverage"
  homepage "https://bondiano.github.io/sych/"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/bondiano/sych/releases/download/v0.4.0/sych-0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "0fb777621af14c86765bc4242995c55934c98fe120bee75a995deea807c2d0e9"
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/sych/releases/download/v0.4.0/sych-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ceab7c97b5d1f30d68a702cfc40479b883a510ef270d00d68c1bc7e783520a6"
    end
    on_intel do
      url "https://github.com/bondiano/sych/releases/download/v0.4.0/sych-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "07d62892e1a54e15d18abafc43b69cb9f4519cc6dee30f894b64580c28d52c32"
    end
  end

  def install
    bin.install "sych"
  end

  test do
    assert_equal "sych #{version}", shell_output("#{bin}/sych --version").strip
  end
end

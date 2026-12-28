class Sych < Formula
  desc "Deterministic AI code reviewer with verified evidence and coverage"
  homepage "https://bondiano.github.io/sych/"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/bondiano/sych/releases/download/v0.5.0/sych-0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "0059960bb755d25b477a44be752cac916acd4054726255e08d93784b23b3707f"
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/sych/releases/download/v0.5.0/sych-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58eb154981563a431c71db79baea99def480d71372f1304c7081f93550f12434"
    end
    on_intel do
      url "https://github.com/bondiano/sych/releases/download/v0.5.0/sych-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89a280537ddb110cad609005b5df8a21c47b9091765b142a0ab9580c9e879a8f"
    end
  end

  def install
    bin.install "sych"
  end

  test do
    assert_equal "sych #{version}", shell_output("#{bin}/sych --version").strip
  end
end

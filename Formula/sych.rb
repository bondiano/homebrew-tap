class Sych < Formula
  desc "Deterministic AI code reviewer with verified evidence and coverage"
  homepage "https://bondiano.github.io/sych/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/bondiano/sych/releases/download/v0.3.0/sych-0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "e76e3dee34fbe059d3b378223b08e4c38deb6b5e634731d9595792083ebafb05"
  end

  on_linux do
    on_arm do
      url "https://github.com/bondiano/sych/releases/download/v0.3.0/sych-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d90f5da11d0e1f174a214e27783ae4a8a7463334a7cb70489e2f610735bc1928"
    end
    on_intel do
      url "https://github.com/bondiano/sych/releases/download/v0.3.0/sych-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cdfcda3f514163cfbb8939bf9a344a13c24603279e322f2a75214c370134e6be"
    end
  end

  def install
    bin.install "sych"
  end

  test do
    assert_equal "sych #{version}", shell_output("#{bin}/sych --version").strip
  end
end

class Cxpm < Formula
  desc "All-in-one C++ toolchain: create, build, run, test and add libraries"
  homepage "https://cxpm.dev"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.0.0/cxpm-aarch64-apple-darwin.tar.gz"
      sha256 "0b8765aceebc3fbcafba9ed5e7c8f8b687ee16477d6eef9c89b105fbcd0d159c"
    end
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.0.0/cxpm-x86_64-apple-darwin.tar.gz"
      sha256 "0d4b9704504b765259e4452608743072216e6e905e4c2465c726b43d2f5be399"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.0.0/cxpm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f115e4ccbededcabbfc4743922ca1cdca0b6b282a72f78a3410c0bcb6fd324f1"
    end
  end

  depends_on "cmake"
  depends_on "ninja"
  depends_on "pkgconf"

  def install
    bin.install "cxpm"
  end

  test do
    assert_match "cxpm #{version}", shell_output("#{bin}/cxpm --version")
  end
end

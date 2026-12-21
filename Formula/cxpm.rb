class Cxpm < Formula
  desc "All-in-one C++ toolchain: create, build, run, test and add libraries"
  homepage "https://cxpm.dev"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.1/cxpm-aarch64-apple-darwin.tar.gz"
      sha256 "61b718fd7dab3ebe6d6c6c0952b2043ff04cff09619e55d96f974328d7495b51"
    end
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.1/cxpm-x86_64-apple-darwin.tar.gz"
      sha256 "83ab35e581b2b8f5c3282a6a3fe9b44bd613d4cb04337700b1d3aebf3e4aa149"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cxpm-dev/cxpm/releases/download/v1.1.1/cxpm-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0b8615a890c84af3f68efdbf7bde5fa4f75381b3ce8e8f2a57aa450f189f718"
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

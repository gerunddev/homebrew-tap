class Jjazy < Formula
  desc "Terminal UI for jj (Jujutsu) version control"
  homepage "https://github.com/gerunddev/jjazy"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gerunddev/jjazy/releases/download/v0.1.0/jjazy_darwin_arm64.tar.gz"
      sha256 "3c9554cffbc2c36b9e22f123787617fe6c49ad41b5a6b308a50bf3952a38e3b7"
    else
      url "https://github.com/gerunddev/jjazy/releases/download/v0.1.0/jjazy_darwin_amd64.tar.gz"
      sha256 "e79c0605e5f6e62c0656951cdccbaa34143a582c29dd6121a39f174445b8013d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gerunddev/jjazy/releases/download/v0.1.0/jjazy_linux_arm64.tar.gz"
      sha256 "e5d9cc44e661be46e351d3106f7ed29febef272f422625520cafd7763d3b42f9"
    else
      url "https://github.com/gerunddev/jjazy/releases/download/v0.1.0/jjazy_linux_amd64.tar.gz"
      sha256 "0d5d3bfedf936a7fba972197f649ca843e387ab64ec5e2cec0002b5f560497f7"
    end
  end

  def install
    bin.install "jjazy"
  end

  test do
    assert_match version.to_s, shell_output("#<built-in function bin>/jjazy --version")
  end
end

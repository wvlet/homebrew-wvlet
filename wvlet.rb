class Wvlet < Formula
  desc "Flow-style query language and engine"
  homepage "https://wvlet.org/wvlet"
  version "2026.12.2"
  license "Apache-2.0"

  # Each package bundles its own Java runtime
  on_macos do
    # No Intel macOS package is released; brew stops there with an architecture message
    depends_on arch: :arm64
    url "https://github.com/wvlet/wvlet/releases/download/v2026.12.2/wvlet-cli-2026.12.2-macos-arm64.tar.gz"
    sha256 "832765ea4d26470ebd3e7a5f75a08b12549a22390fd534fc7effc99b535eb5f7"
  end

  on_linux do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.2/wvlet-cli-2026.12.2-linux-arm64.tar.gz"
      sha256 "e905cd1c039ba77557de5efd0cd0b6420952c90f602c006d0b28fda7b5f84de3"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.2/wvlet-cli-2026.12.2-linux-x64.tar.gz"
      sha256 "3afdf1065b42daeb02c839b9b5b4db1b809226f260180e0482005189ca0318dc"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wvlet", libexec/"bin/wv"
  end

  test do
    # JAVA_HOME names no JDK, so this passes only on the bundled runtime
    ENV["JAVA_HOME"] = testpath/"none"
    output = shell_output("#{bin}/wvlet run 'from [[20],[22]] as t(x) agg x.sum as total'")
    assert_match "42", output
  end
end

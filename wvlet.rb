class Wvlet < Formula
  desc "Flow-style query language and engine"
  homepage "https://wvlet.org/wvlet"
  version "2027.1.0"
  license "Apache-2.0"

  # Each package bundles its own Java runtime
  on_macos do
    # No Intel macOS package is released; brew stops there with an architecture message
    depends_on arch: :arm64
    url "https://github.com/wvlet/wvlet/releases/download/v2027.1.0/wvlet-cli-2027.1.0-macos-arm64.tar.gz"
    sha256 "f0d0e01cd7b0c864fbf1be6fc24aa1e62bf43d145c4610d3992856f14d36d631"
  end

  on_linux do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2027.1.0/wvlet-cli-2027.1.0-linux-arm64.tar.gz"
      sha256 "8ae4e44c3a5a4cb858e7394c8e07fffd376d4c36d94987ae450b0de519a91f19"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2027.1.0/wvlet-cli-2027.1.0-linux-x64.tar.gz"
      sha256 "e6be250498da2557c06b7b87b1f5ea1493fb88bae8472217ff3c0db14d5b02a4"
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

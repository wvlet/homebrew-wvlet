class Wvlet < Formula
  desc "Flow-style query language and engine"
  homepage "https://wvlet.org/wvlet"
  version "2026.12.3"
  license "Apache-2.0"

  # Each package bundles its own Java runtime
  on_macos do
    # No Intel macOS package is released; brew stops there with an architecture message
    depends_on arch: :arm64
    url "https://github.com/wvlet/wvlet/releases/download/v2026.12.3/wvlet-cli-2026.12.3-macos-arm64.tar.gz"
    sha256 "a0219318f684d64deaf08fca0cb6966556756ba6da791cab293762a8ec58d505"
  end

  on_linux do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.3/wvlet-cli-2026.12.3-linux-arm64.tar.gz"
      sha256 "a079061d6b19f84dcbac34ff3dd6c7c11b62ce19a5471ac37cf473153e21ee9d"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.3/wvlet-cli-2026.12.3-linux-x64.tar.gz"
      sha256 "805a4b16c145f307db087be200afeea9fab05f530f18aec49fc25c6cc0f2aa2c"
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

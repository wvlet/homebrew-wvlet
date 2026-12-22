class Wvlet < Formula
  desc "Flow-style query language and engine"
  homepage "https://wvlet.org/wvlet"
  version "2026.12.1"
  license "Apache-2.0"

  # Each package bundles its own Java runtime
  on_macos do
    # No Intel macOS package is released; brew stops there with an architecture message
    depends_on arch: :arm64
    url "https://github.com/wvlet/wvlet/releases/download/v2026.12.1/wvlet-cli-2026.12.1-macos-arm64.tar.gz"
    sha256 "d6f11190ee6605029a0677db6a28038d238fe574bf6b8708ebbd111f715c0375"
  end

  on_linux do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.1/wvlet-cli-2026.12.1-linux-arm64.tar.gz"
      sha256 "e5a7313882a5c82e47329d7bccf9a1fb4b35feb16b0267903eee113a9c34859a"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.1/wvlet-cli-2026.12.1-linux-x64.tar.gz"
      sha256 "495a25533862dcf131646e613be49b9df0258d350a226b66eb97bb5000920c45"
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

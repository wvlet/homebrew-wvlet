class Wvlet < Formula
  desc "Flow-style query language and engine"
  homepage "https://wvlet.org/wvlet"
  version "2026.12.0"
  license "Apache-2.0"

  # Each package bundles its own Java runtime
  on_macos do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.0/wvlet-cli-2026.12.0-macos-arm64.tar.gz"
      sha256 "af918429f3553f408573fb22846603388e6b8b4267156e51cf5895e2e7d1802c"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.0/wvlet-cli-2026.12.0-macos-x64.tar.gz"
      sha256 "28d0bf2e8ad913714f930788f87a6cdf64800c9fe3f141aa9deabfc918c00f2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.0/wvlet-cli-2026.12.0-linux-arm64.tar.gz"
      sha256 "a7f1d94f756e70b8f0145e6919703ad0ad200a3ab75da6b95ae1450939ff2ce8"
    end
    on_intel do
      url "https://github.com/wvlet/wvlet/releases/download/v2026.12.0/wvlet-cli-2026.12.0-linux-x64.tar.gz"
      sha256 "1f3a48630d4ee9f6a298c382792ef28438d48000d2797fdb9ea654cb0d81c401"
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

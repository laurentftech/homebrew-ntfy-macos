class NtfyMacos < Formula
  desc "Native macOS CLI notifier and automation agent for ntfy"
  homepage "https://github.com/laurentftech/ntfy-macos"
  url "https://github.com/laurentftech/ntfy-macos/releases/download/v1.6.1/ntfy-macos-v1.6.1.tar.gz"
  sha256 "49908edace26fa2995166e57ad0b3afb51a8282ce0c237661369e8d3454135e6"
  license "MIT"
  version "v1.6.1"

  # Prebuilt universal app from the GitHub release: building from source
  # needs a full Xcode and breaks with Command Line Tools only
  # (homebrew-ntfy-macos#1) and with Xcode 27.3 (homebrew-ntfy-macos#2).
  depends_on macos: :ventura

  def install
    # The archive holds only ntfy-macos.app, so Homebrew has already
    # changed into the bundle: its Contents go into prefix/ntfy-macos.app.
    (prefix/"ntfy-macos.app").install Dir["*"]
    bin.install_symlink prefix/"ntfy-macos.app/Contents/MacOS/ntfy-macos"
  end

  service do
    run [opt_prefix/"ntfy-macos.app/Contents/MacOS/ntfy-macos", "serve"]
    keep_alive crashed: true
    log_path var/"log/ntfy-macos/stdout.log"
    error_log_path var/"log/ntfy-macos/stderr.log"
  end

  def caveats
    <<~EOS
      To add ntfy-macos to Launchpad:
        sudo ln -sf #{opt_prefix}/ntfy-macos.app /Applications/
    EOS
  end

  test do
    system bin/"ntfy-macos", "help"
  end
end

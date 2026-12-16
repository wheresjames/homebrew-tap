class Captionfx < Formula
  desc "Audio-reactive effects in the title bar, desktop widget and menu bar"
  homepage "https://github.com/wheresjames/captionfx"
  url "https://github.com/wheresjames/captionfx/archive/refs/tags/v3.0.2.tar.gz"
  sha256 "cc8e9c670c9fd7644c5cc2ea69a546f3728be973c635e6278f780e5f6b3a51a0"
  license "MIT"
  head "https://github.com/wheresjames/captionfx.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on macos: :sonoma # 14.4 or newer: the Core Audio process tap
  depends_on "qtbase"

  def install
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja",
           "-DCAPTIONFX_BUILD_TESTING=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  def caveats
    <<~EOS
      CaptionFX runs from the menu bar. Start it with:
        captionfx &
      Its Settings (General) can start it at login.

      The first start asks for permission to record system audio, which CaptionFX analyses
      (System Settings > Privacy & Security > Screen & System Audio Recording). macOS may
      ask again after an upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/captionfx --version")
    assert_match "scope", shell_output("#{bin}/captionfx-render --list")
  end
end

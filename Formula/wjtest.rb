class Wjtest < Formula
  include Language::Python::Virtualenv

  desc "Run your software on fresh Linux, Windows and macOS containers and VMs"
  homepage "https://github.com/wheresjames/wjtest"
  url "https://github.com/wheresjames/wjtest/releases/download/v1.0.0/wjtest-1.0.0.tar.gz"
  sha256 "82e83b9c5252037e07b2b179f147dd1a713aa135b2d543d2f96a6df98d2fd1c5"
  license "MIT"
  head "https://github.com/wheresjames/wjtest.git", branch: "master"

  depends_on "cryptography"
  depends_on :macos
  depends_on "python@3.15"
  depends_on "qemu"
  depends_on "rsync"
  depends_on "swtpm"
  depends_on "xorriso"

  resource "aiohappyeyeballs" do
    url "https://files.pythonhosted.org/packages/ce/f4/eec0465c2f67b2664688d0240b3212d5196fd89e741df67ddb81f8d35658/aiohappyeyeballs-2.7.1.tar.gz"
    sha256 "065665c041c42a5938ed220bdcd7230f22527fbec085e1853d2402c8a3615d9d"
  end

  resource "aiohttp" do
    url "https://files.pythonhosted.org/packages/6c/4c/bdccd81e9ee225b69c60e7766c9a5b05364f118f4d383713b89a682d772d/aiohttp-3.14.5.tar.gz"
    sha256 "5558a7f5a05af9ecf744af91e5baefc436f93c9333e656c27ec253f9a6bbe178"
  end

  resource "aiosignal" do
    url "https://files.pythonhosted.org/packages/61/62/06741b579156360248d1ec624842ad0edf697050bbaf7c3e46394e106ad1/aiosignal-1.4.0.tar.gz"
    sha256 "f47eecd9468083c2029cc99945502cb7708b082c232f9aca65da147157b251c7"
  end

  resource "attrs" do
    url "https://files.pythonhosted.org/packages/9a/8e/82a0fe20a541c03148528be8cac2408564a6c9a0cc7e9171802bc1d26985/attrs-26.1.0.tar.gz"
    sha256 "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
  end

  resource "frozenlist" do
    url "https://files.pythonhosted.org/packages/2d/f5/c831fac6cc817d26fd54c7eaccd04ef7e0288806943f7cc5bbf69f3ac1f0/frozenlist-1.8.0.tar.gz"
    sha256 "3ede829ed8d842f6cd48fc7081d7a41001a56f1f38603f9d49bf3020d59a31ad"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/7b/f2/49de8a3ad60ecb57466235a74f9446cf644604ae187b9d8bde736ba95a62/idna-3.21.tar.gz"
    sha256 "13c8b14853c5c336eaab526f3390817e9c8fcd8fa175abdd1a7480a5c94f99cb"
  end

  resource "multidict" do
    url "https://files.pythonhosted.org/packages/7b/6b/29ef8e752f5854dcc267ded0652c475bec99b86f255957a0d4fcad657b18/multidict-7.2.1.tar.gz"
    sha256 "e8af3e6f1bdbc31fd762b094133b478b89988eaebc63cbe82b1d9e3bbd15cede"
  end

  resource "propcache" do
    url "https://files.pythonhosted.org/packages/b3/9a/9fbf4e4ec0c2d7f1c32519fff782ef467859b8faa9fbc5331a96f6395d43/propcache-0.5.4.tar.gz"
    sha256 "ff6b113f50bc066a698db5d944d2c6dc7507168dd3341e255a8892fd0715a558"
  end

  resource "yarl" do
    url "https://files.pythonhosted.org/packages/75/16/e8be8e2fb175bbf41a0680381a319f1199fae256588241a2ac8677eafb49/yarl-1.25.1.tar.gz"
    sha256 "03dd38de09bc213e9a8b29761eec33ee1d5318dac0e49d8af36e4d27830e23a7"
  end

  def install
    virtualenv_install_with_resources
  end

  # The tray's Qt, put in wjtest's environment by `wjtest tray install --qt`: an upgrade replaced
  # the environment, so it goes back in when it was there before. The environment has no pip of
  # its own: Homebrew's Python's pip installs into it.
  post_install_steps do
    if_path_exists "wjtest/tray-qt", base: :var do
      run "opt/python@3.15/bin/python3.15",
          base:           :homebrew_prefix,
          args:           [
            "-m", "pip", "--python", "{{HOMEBREW_PREFIX}}/opt/wjtest/libexec/bin/python",
            "install", "--quiet", "--no-cache-dir", "PySide6-Essentials"
          ],
          must_succeed:   false,
          network_access: true,
          writable_paths: ["."],
          writable_base:  :libexec
    end
  end

  def caveats
    <<~EOS
      To start wjtestd at login:
        wjtest service install
      (after `brew upgrade wjtest`, run it again to restart wjtestd on the new version)

      Containers (Colima and Docker):
        wjtest doctor install docker
      macOS VMs need the Command Line Tools:
        xcode-select --install
      The tray needs Qt; this puts PySide6 in wjtest's environment:
        wjtest tray install --qt

      Then `wjtest doctor` says what's still missing.
      Before `brew uninstall wjtest`: wjtest service uninstall; wjtest tray uninstall;
      then quit the tray (its menu: Quit tray)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wjtest --version")
    system bin/"wjtest", "help"
  end
end

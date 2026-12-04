class DarkModeNotify < Formula
  desc "Run a script whenever dark mode changes in macOS"
  homepage "https://github.com/bouk/dark-mode-notify"
  url "https://github.com/bouk/dark-mode-notify/archive/4d7fe211f81c5b67402fad4bed44995344a260d1.tar.gz"
  version "0.1.0"
  sha256 "794d588c2f743b982214900fd565e0986badf42f829fd995962280dd585d33ec"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/#{name}"
  end

  post_install_steps do
    mkdir_p ".", base: :etc
    touch "onInterfaceThemeChange", base: :etc
  end

  test do
    assert_predicate bin/"dark-mode-notify", :executable?
  end

  service do
    run [opt_bin/"dark-mode-notify", etc/"onInterfaceThemeChange"]
    keep_alive true
    log_path var/"log/dark-mode-notify.log"
    error_log_path var/"log/dark-mode-notify.log"
  end
end

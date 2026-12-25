cask "dissent-app" do
  version "0.0.41"
  sha256 "d31559e994798b47b3cf1440db3565fa0cfff7a9b1c67e49470509569cb8963e"

  url "https://github.com/diamondburned/dissent/archive/refs/tags/v#{version}.tar.gz"
  name "Dissent"
  desc "App bundle for the dissent formula, a GTK4 Discord client"
  homepage "https://github.com/diamondburned/dissent"

  livecheck do
    formula "dissent"
  end

  depends_on formula: "dissent"
  depends_on formula: "librsvg"
  depends_on :macos

  app "Dissent.app"

  preflight_steps do
    mkdir_p "Dissent.app/Contents/MacOS"
    symlink "bin/dissent", "Dissent.app/Contents/MacOS/dissent",
            source_base: :formula_opt_prefix, source_formula: "dissent"

    mkdir_p "icon.iconset"
    run "{{HOMEBREW_PREFIX}}/opt/librsvg/bin/rsvg-convert",
        args: ["--width=1024", "--height=1024",
               "--output={{staged_path}}/icon.iconset/icon_512x512@2x.png",
               "{{staged_path}}/dissent-{{version}}/internal/icons/hicolor/scalable/apps/so.libdb.dissent.svg"]
    mkdir_p "Dissent.app/Contents/Resources"
    run "/usr/bin/iconutil",
        args: ["--convert", "icns", "--output", "{{staged_path}}/Dissent.app/Contents/Resources/icon.icns",
               "{{staged_path}}/icon.iconset"]

    write_file "Dissent.app/Contents/Info.plist", <<~XML
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
        <key>CFBundleExecutable</key>
        <string>dissent</string>
        <key>CFBundleIconFile</key>
        <string>icon.icns</string>
        <key>CFBundleIdentifier</key>
        <string>so.libdb.dissent</string>
        <key>CFBundleName</key>
        <string>Dissent</string>
        <key>CFBundlePackageType</key>
        <string>APPL</string>
        <key>CFBundleShortVersionString</key>
        <string>{{version}}</string>
        <key>NSHighResolutionCapable</key>
        <true/>
      </dict>
      </plist>
    XML
  end
end

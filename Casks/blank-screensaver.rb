cask "blank-screensaver" do
  version "2.1.1"
  sha256 "fa35c8bd75f09a01abc27cf723bf56b3844ace6b5f911592e75bd9040861edff"

  url "https://github.com/theseal/macos-blank-screensaver/archive/#{version}.tar.gz"
  name "Blank"
  desc "Blank (black) screensaver"
  homepage "https://github.com/theseal/macos-blank-screensaver"

  if MacOS.version == :mojave || MacOS.version >= :big_sur
    screen_saver "macos-blank-screensaver-#{version}/Blank.saver"
  else
    screen_saver "macos-blank-screensaver-#{version}/Blank.qtz"
  end

  preflight_steps do
    remove ["Blank.qtz", "Blank.saver"],
           base: :screen_saverdir,
           recursive: true
  end

  if MacOS.version >= :big_sur
    postflight_steps steps: [
      {
        type:            "run",
        command:         "/usr/bin/xattr",
        args:            ["-d", "com.apple.quarantine", "Blank.saver"],
        chdir:           { base: "screen_saverdir", path: "." },
        writable_paths:  [{ base: "screen_saverdir", path: "Blank.saver" }],
        allow_failure:   true,
        suppress_stderr: true,
      },
    ]
  end

  caveats <<~EOS
    NOTE: Enable the screensaver named "Blank" in "Desktop & Screen saver".
    `open /System/Library/PreferencePanes/DesktopScreenEffectsPref.prefPane`
  EOS
end

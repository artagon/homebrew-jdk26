cask "jdk26ea" do
  arch arm: "aarch64", intel: "x64"

  version "26.0.2,10"
  # Installs to: /Library/Java/JavaVirtualMachines/jdk-26-ea.jdk
  # Supports: macOS ARM64 (Apple Silicon) and x64 (Intel)
  sha256 arm:   "c99b35ad3063ef555361a243c44280b048e24e3cbbc4a59ee3b368e5a8958f3a",
         intel: "c258f17d4095c0cda0489d33fc4988d4be193a280b7e1f045e961699dedbfc65"

  url "https://download.java.net/java/GA/jdk#{version.csv.first}/818d462d89b645c7a1aad49066c454e5/#{version.csv.second}/GPL/openjdk-#{version.csv.first}_macos-#{arch}_bin.tar.gz"
  name "OpenJDK 26"
  desc "OpenJDK 26 (legacy jdk26ea token)"
  homepage "https://jdk.java.net/26/"

  postflight do
    staged_root = staged_path.realpath
    candidates = Dir["#{staged_root}/jdk-*.jdk"]
    odie "Expected exactly one JDK bundle in #{staged_root}, found #{candidates.length}" if candidates.length != 1

    jdk_src = Pathname(candidates.first).realpath
    odie "Staged JDK bundle #{jdk_src} is not a directory" unless jdk_src.directory?
    odie "Resolved JDK path escapes staging area" unless jdk_src.to_s.start_with?(staged_root.to_s)

    jdk_target = Pathname("/Library/Java/JavaVirtualMachines/jdk-26-ea.jdk")
    if jdk_target.exist?
      ohai "Removing existing JDK at #{jdk_target}"
      removal = system_command "/bin/rm",
                               args: ["-rf", jdk_target.to_s],
                               sudo: true
      odie "Failed to remove existing JDK at #{jdk_target}" unless removal.success?
    end

    ohai "Installing OpenJDK 26 to #{jdk_target}"
    install = system_command "/usr/bin/ditto",
                             args: ["--noqtn", jdk_src.to_s, jdk_target.to_s],
                             sudo: true
    odie "Failed to install JDK to #{jdk_target}" unless install.success?
  end

  uninstall delete: "/Library/Java/JavaVirtualMachines/jdk-26-ea.jdk"
end

class Jdk26ea < Formula
  desc "OpenJDK 26 (legacy jdk26ea token)"
  homepage "https://jdk.java.net/26/"
  version "26.0.2+10"
  on_macos do
    if Hardware::CPU.arm?
      url "https://download.java.net/java/GA/jdk26.0.2/818d462d89b645c7a1aad49066c454e5/10/GPL/openjdk-26.0.2_macos-aarch64_bin.tar.gz"
      sha256 "c99b35ad3063ef555361a243c44280b048e24e3cbbc4a59ee3b368e5a8958f3a"
    else
      url "https://download.java.net/java/GA/jdk26.0.2/818d462d89b645c7a1aad49066c454e5/10/GPL/openjdk-26.0.2_macos-x64_bin.tar.gz"
      sha256 "c258f17d4095c0cda0489d33fc4988d4be193a280b7e1f045e961699dedbfc65"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://download.java.net/java/GA/jdk26.0.2/818d462d89b645c7a1aad49066c454e5/10/GPL/openjdk-26.0.2_linux-aarch64_bin.tar.gz"
      sha256 "0ce6516c459e635d9f263f9b3492d83ec2c1ee26db128a6d904cae3d3096ceee"
    else
      url "https://download.java.net/java/GA/jdk26.0.2/818d462d89b645c7a1aad49066c454e5/10/GPL/openjdk-26.0.2_linux-x64_bin.tar.gz"
      sha256 "2da09e9db53e5c4f9eeec045f49e7d8fbcd8e4153edbf0c269f520ff82fd4198"
    end
  end
  def install
    libexec.install Dir["*"]
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end
  test do
    (testpath/"Hello.java").write <<~JAVA
      class Hello {
          public static void main(String[] args) {
              System.out.println("hi");
          }
      }
    JAVA
    system "#{bin}/javac", "--enable-preview", "--release", "26", "Hello.java"
    assert_match(/26/, shell_output("#{bin}/java --enable-preview Hello"))
  end
end

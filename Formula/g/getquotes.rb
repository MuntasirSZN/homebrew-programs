class Getquotes < Formula
  desc "Simple cli tool to get quotes in your terminal using WikiQuotes"
  homepage "https://github.com/MuntasirSZN/getquotes"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MuntasirSZN/getquotes/releases/download/v0.8.0/getquotes-aarch64-apple-darwin.tar.gz"
      sha256 "075f346a399d94b69d6768d00165c4aca83356a00db4d44d778f5843809ed862"
    end
    on_intel do
      url "https://github.com/MuntasirSZN/getquotes/releases/download/v0.8.0/getquotes-x86_64-apple-darwin.tar.gz"
      sha256 "c550118b29d5d391e269615afa171bfb73d9be7bffce6ca88dd294f518a504eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MuntasirSZN/getquotes/releases/download/v0.8.0/getquotes-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eebef1d81e98d640e78f970fa591b36fbd6cf390db3cc5a709953a7cbaf9672f"
    end
    on_intel do
      url "https://github.com/MuntasirSZN/getquotes/releases/download/v0.8.0/getquotes-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5346289315373bef49bf026dbb659e4b3013d4ea410173f985d801c730248ce4"
    end
  end

  def install
    bin.install "getquotes"
    man1.install "man/getquotes.1"
    bash_completion.install "completions/getquotes.bash"
    zsh_completion.install "completions/_getquotes"
    fish_completion.install "completions/getquotes.fish"
  end

  test do
    assert_match "getquotes v", shell_output("#{bin}/getquotes --version")
    assert_match "Usage: getquotes", shell_output("#{bin}/getquotes --help")
    assert_path_exists prefix / "share/man/man1/getquotes.1"
    system bin / "getquotes"
  end
end

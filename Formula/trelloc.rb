class Trelloc < Formula
  desc "Unofficial Trello CLI and MCP server"
  homepage "https://github.com/mulhamna/trello-commands"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mulhamna/trello-commands/releases/download/v1.4.0/trelloc-macos-aarch64.tar.gz"
      sha256 "5928970a86226caa8bc897f7f0e1d4ec9535652a26a5f32a635c79600846bede"
    end
    on_intel do
      url "https://github.com/mulhamna/trello-commands/releases/download/v1.4.0/trelloc-macos-x86_64.tar.gz"
      sha256 "e233c5629aef83a005e7d476c3dcda1db1c87a7a471136d2a60b5e04180271e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mulhamna/trello-commands/releases/download/v1.4.0/trelloc-linux-aarch64.tar.gz"
      sha256 "c0319673bcba4be3b9fc31f438042861d5f8a4d9f59ae673324692f698b6ffd9"
    end
    on_intel do
      url "https://github.com/mulhamna/trello-commands/releases/download/v1.4.0/trelloc-linux-x86_64.tar.gz"
      sha256 "ac743700283cf5621136dcc1904ee005aef12fe1f284db1c79acebb16db52871"
    end
  end

  def install
    bin.install Dir["trelloc-*"].first => "trelloc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trelloc --version")
  end
end

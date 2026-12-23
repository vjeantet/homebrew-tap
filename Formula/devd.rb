class Devd < Formula
  desc "Local webserver for developers"
  homepage "https://github.com/vjeantet/devd"
  url "https://github.com/vjeantet/devd/archive/refs/tags/v26.1.tar.gz"
  sha256 "deca60d67c231ea4c8e766b3963012f438bf3c05a151cc9d9b64dba7e871502a"
  license "MIT"
  head "https://github.com/vjeantet/devd.git", branch: "master"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/devd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devd --version 2>&1")
  end
end

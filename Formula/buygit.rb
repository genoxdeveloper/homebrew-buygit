# Homebrew formula for @buygit/cli.
#
# Operator setup:
#   1. Create a public GitHub repo named `homebrew-buygit` under the
#      `genoxdeveloper` (or buygit) org.
#   2. Copy this file into Formula/buygit.rb in that repo.
#   3. Commit + push.
#   4. End users install with:
#        brew tap genoxdeveloper/buygit
#        brew install buygit
#
# Updating: on every @buygit/cli npm publish, rerun `npm view
# @buygit/cli@<new-ver> dist` to get the new shasum, bump `url` +
# `sha256` here, push to the tap repo.
class Buygit < Formula
  desc "License-aware Git asset discovery — search 78k+ curated, license-tagged Git assets from the terminal"
  homepage "https://buygit.com/mcp"
  url "https://registry.npmjs.org/@buygit/cli/-/cli-0.3.0.tgz"
  # sha256 computed from https://registry.npmjs.org/@buygit/cli/-/cli-0.3.0.tgz
  sha256 "6cec5fc21e941518bc5132693b7885481ea0bd4a86dccd7728f746af5e151ea8"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "-g", "--prefix=#{libexec}", "@buygit/cli@#{version}"
    bin.install_symlink Dir["#{libexec}/bin/buygit"]

    # Install shell completions from the bundled `buygit completion` subcommand.
    generate_completions_from_executable(bin/"buygit", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/buygit --version")
    # Smoke against the live, free, no-auth API. This will fail if the
    # tap is published while buygit.com is down; that's expected.
    assert_match "BuyGit Open Index", shell_output("#{bin}/buygit stats")
  end
end

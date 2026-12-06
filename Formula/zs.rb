class Zs < Formula
  desc "Zero Shot CLI — instant AI text rewriting across 996 specialized lenses"
  homepage "https://zeroshot.now"
  url "https://zeroshot.now/download/zs.mjs"
  version "2.5.0"
  sha256 "578a99b01e169511113ee72a9749693d38f8f29c755fbc08a33752da13a87a11"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "zs.mjs"
    (bin/"zs").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/zs.mjs" "$@"
    EOS
    chmod 0755, bin/"zs"
  end

  def caveats
    <<~EOS
      Sign in for 50 free transforms & synced Voice DNA:
        zs login

      Or run 100% offline with local Ollama ($0):
        echo "rough draft" | zs --local --model llama3.2 -l polish
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zs --version")
  end
end

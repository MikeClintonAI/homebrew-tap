class Zs < Formula
  desc "Zero Shot CLI: instant AI text rewriting across 996 specialized lenses"
  homepage "https://zeroshot.now"
  url "https://zeroshot.now/download/zs.mjs"
  version "2.5.3"
  sha256 "610e0fc7a028b1a06ae8b096d20b7a791f7710b12053503c89c58248e1fc3b03"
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

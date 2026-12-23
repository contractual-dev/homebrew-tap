# Generated from distribution.tsv by Contractual's verified promotion workflow.
class Contractual < Formula
  desc "Schema contract lifecycle for OpenAPI and JSON Schema"
  homepage "https://contractual.dev"
  version "0.2.0-beta.0"
  license "Apache-2.0"

  conflicts_with "contractual-beta", because: "both install the contractual executable"

  on_macos do
    on_intel do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.2.0-beta.0/contractual_0.2.0-beta.0_darwin_amd64.tar.gz"
      sha256 "046ce23f6c3b9230a66c6bb8b41f98923ab2f0fdc36591ba54bc2b445b2f3c9a"
    end
    on_arm do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.2.0-beta.0/contractual_0.2.0-beta.0_darwin_arm64.tar.gz"
      sha256 "a97773b08c6d43a7b09874c293b341208d1070fc34c93c7de6e100cd1eb7c3db"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.2.0-beta.0/contractual_0.2.0-beta.0_linux_amd64.tar.gz"
      sha256 "8605ba216e046d6ca2910262b322dd7da219bbdc3c729923703358104e0383ee"
    end
    on_arm do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.2.0-beta.0/contractual_0.2.0-beta.0_linux_arm64.tar.gz"
      sha256 "5830b2931dd81c21e6f1915525017aec44c89616b1025829ba60426a123c9d86"
    end
  end

  def install
    bin.install "contractual"
    pkgshare.install "LICENSE", "NOTICE", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/contractual --version").strip
    assert_match "init", shell_output("#{bin}/contractual --help")
    (testpath/"order.schema.json").write <<~JSON
      {"type":"object","properties":{"id":{"type":"string"}},"required":["id"]}
    JSON
    system bin/"contractual", "init", "--yes", "--initial-version", "1.0.0"
    assert_path_exists testpath/"contractual.yaml"
    system bin/"contractual", "lint"
    assert_match "no changes", shell_output("#{bin}/contractual diff")
    File.write(testpath/"order.schema.json", <<~JSON)
      {"type":"object","properties":{"id":{"type":"number"}},"required":["id"]}
    JSON
    shell_output("#{bin}/contractual breaking", 1)
    system bin/"contractual", "changeset"
    assert_match "2.0.0", shell_output("#{bin}/contractual version --yes --json")
    assert_match "2.0.0", (testpath/".contractual/versions.json").read
    assert_match "no changes", shell_output("#{bin}/contractual diff")
  end
end

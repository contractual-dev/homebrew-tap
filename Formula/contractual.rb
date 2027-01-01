# Generated from distribution.tsv by Contractual's verified promotion workflow.
class Contractual < Formula
  desc "Schema contract lifecycle for OpenAPI and JSON Schema"
  homepage "https://contractual.dev"
  version "0.3.0"
  license "Apache-2.0"

  conflicts_with "contractual-beta", because: "both install the contractual executable"

  on_macos do
    on_intel do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.3.0/contractual_0.3.0_darwin_amd64.tar.gz"
      sha256 "110798fdc351e80b82a53d79c1da49647e1e8723c7baca9a2de49f4008bd508e"
    end
    on_arm do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.3.0/contractual_0.3.0_darwin_arm64.tar.gz"
      sha256 "bca1e75a3791ae5c73f9e68d48cf68866cb5547c4638db1a33364cce7ec18565"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.3.0/contractual_0.3.0_linux_amd64.tar.gz"
      sha256 "053ff1322cae94cf3d34c28cda1877a6bd4a265048b5622848452f5980b286b6"
    end
    on_arm do
      url "https://github.com/contractual-dev/contractual/releases/download/v0.3.0/contractual_0.3.0_linux_arm64.tar.gz"
      sha256 "4748bedfed2bd21cac143ea5e50c35e2d932366b0dd5a0ac3a75a8fa99dd3874"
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
    system bin/"contractual", "project", "init", "--path", "order.schema.json", "--name", "orders", "--yes", "--initial-version", "1.0.0"
    assert_path_exists testpath/"contractual.yaml"
    assert_match "1.0.0", (testpath/".contractual/contracts/orders/version.json").read
    assert_match "orders: initial", (testpath/".contractual/changesets/initial-orders.md").read
    refute (testpath/".contractual/snapshots").exist?
    system bin/"contractual", "contract", "lint", "orders"
    system "git", "init", "-q", "-b", "main"
    system "git", "add", "."
    system "git", "-c", "user.name=Example", "-c", "user.email=test@example.invalid", "commit", "-qm", "Register Orders"
    File.write(testpath/"order.schema.json", <<~JSON)
      {"type":"object","properties":{"id":{"type":"number"}},"required":["id"]}
    JSON
    assert_match "major", shell_output("#{bin}/contractual contract diff orders --since main")
    shell_output("#{bin}/contractual contract breaking orders --since main", 1)
  end
end

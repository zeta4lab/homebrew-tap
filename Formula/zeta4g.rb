# Generated from signed release-manifest.json (v1.10.0). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-base-1.10.0-darwin-aarch64.tar.gz"
      sha256 "fd28925d0fba8abc11bae2ae932548ad47f459ac640501bd6174f684b7ec17be"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-cli-1.10.0-darwin-aarch64.tar.gz"
        sha256 "6e58343c55928b51f7a3b680f22f9c1e23294849885bdb55100a198f6ca17c53"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-mcp-1.10.0-darwin-aarch64.tar.gz"
        sha256 "a4b2f51a17cd844f88542dfb8e1193aed66dacb4118ccd6af3d986052b934898"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-index-1.10.0-darwin-aarch64.tar.gz"
        sha256 "29d56281e03cbed04a9a69dcfc4f0bc8717e15b862b6ebcf0158a40eb8e8db8d"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-auth-1.10.0-darwin-aarch64.tar.gz"
        sha256 "1a27f0665a65a444805529c0f8d054d4a6d8a333cf20f1288ec6069e47c14dc9"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-base-1.10.0-linux-aarch64.tar.gz"
      sha256 "de2e08e94c0b3ecaee9b40a1134a37e9dafc129bb592be9811a3c89a56d76743"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-cli-1.10.0-linux-aarch64.tar.gz"
        sha256 "2e858926954905aad3f3563c94c451a3e4860c3d2b95abc8b2505d8edea5d2c0"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-mcp-1.10.0-linux-aarch64.tar.gz"
        sha256 "f9027f7328c0d7df693f466cc51b9db3705803253dc1dace09ea6f082e0af3ee"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-index-1.10.0-linux-aarch64.tar.gz"
        sha256 "b190e8092c4882ff031191f8ba82520d6241e31bba464a80bccd77755c0fdce3"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-auth-1.10.0-linux-aarch64.tar.gz"
        sha256 "68226d57805c4359e4e42e8679757410ff70b93537f8afe123f2ec58d49cb1b1"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-base-1.10.0-linux-x86_64.tar.gz"
      sha256 "60278415d4a1288f117998dae8392e1c6ea1d249787274d80d97f9235020909e"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-cli-1.10.0-linux-x86_64.tar.gz"
        sha256 "6c75e2812d3a24e9ca80ddf8f8d93e8f412ec92cd7cde6bbf6c9ee2824c3a04d"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-mcp-1.10.0-linux-x86_64.tar.gz"
        sha256 "c3a6fe0c1ab1f2b8be6e9f6028cf344d053c4c0acd659e17bc41062e22f7795b"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-index-1.10.0-linux-x86_64.tar.gz"
        sha256 "050c42cde8f6c264061c33c4102422c4af75d9c2c2dea00c453ee3e841a3c0c1"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.10.0/zeta4g-auth-1.10.0-linux-x86_64.tar.gz"
        sha256 "ab79f2cabb7c0d4a082334c582bd1b59995052fcc374270f0107c0809dd948fb"
      end
    end
  end

  def install
    (libexec/"zeta4g-brew-home").write "1"
    bin.install "bin/zeta4gd"
    doc.install Dir["docs/*"]
    doc.install "README.md" if File.exist?("README.md")

    resource("z4g").stage do
      bin.install "bin/z4g"
      (doc/"cli").install Dir["docs/*"]
    end

    resource("zeta4g-mcp").stage do
      bin.install "bin/zeta4g-mcp"
      (doc/"mcp").install Dir["docs/*"]
    end

    resource("zeta4g-index").stage do
      bin.install "bin/zeta4g-index"
      (doc/"index").install Dir["docs/*"]
    end

    resource("zeta4g-auth").stage do
      bin.install "bin/zeta4g-auth"
      (doc/"auth").install Dir["docs/*"]
    end
  end

  post_install_steps do
    mkdir_p "zeta4g", base: :var
    mkdir_p "log/zeta4g", base: :var
    set_permissions "zeta4g", "0700", base: :var, recursive: false
    set_permissions "log/zeta4g", "0700", base: :var, recursive: false
  end

  service do
    run [
      opt_bin/"zeta4gd",
      "--config-dir",
      var/"zeta4g/config",
      "--data-dir",
      var/"zeta4g/databases",
      "--log-dir",
      var/"log/zeta4g",
    ]
    environment_variables ZETA4G_HOME: var/"zeta4g"
    keep_alive true
    working_dir var/"zeta4g"
    log_path var/"log/zeta4g/stdout.log"
    error_log_path var/"log/zeta4g/stderr.log"
  end

  def caveats
    <<~EOS
      Base v2 enrollment requires email verification. The server renews automatically.
      Keep existing internal v1 registrations in place.

      Local development quick start (preserves existing data):
        ZETA4G_HOME=#{var}/zeta4g z4g server init --edition base
        ZETA4G_HOME=#{var}/zeta4g z4g setup
        ZETA4G_HOME=#{var}/zeta4g z4g setup --status
        ZETA4G_HOME=#{var}/zeta4g zeta4gd --profile local-test --no-auth

      Background service (after configuring #{var}/zeta4g/config/server.toml):
        brew services start zeta4g

      MCP stdio bridge (local-test; spawned on demand by Claude Code / Codex / Antigravity):
        command: #{opt_bin}/zeta4g-mcp
        args:    ["--server-url", "http://127.0.0.1:9044", "--edition", "base", "--profile", "local-test", "--no-auth"]

      GraphRAG indexer (local corpus ingestion & query embedding):
        #{opt_bin}/zeta4g-index dir ./docs --pattern '*.md' --database zeta4g --index knowledge --mode graphrag
        #{opt_bin}/zeta4g-index reindex ./docs --strategy incremental --dry-run
        #{opt_bin}/zeta4g-index embed "search query" --json

      Review the server LICENSE included with this version.
      Registration is for your own use. Obtain separate written permission
      before offering third-party SaaS, hosting, managed or cloud services.
      The tap's Apache-2.0 license applies to the formula definitions.

      License and third-party notices are installed under:
        #{doc}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zeta4gd --version")
    assert_match version.to_s, shell_output("#{bin}/z4g --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-mcp --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-index --version")
    assert_match version.to_s, shell_output("#{bin}/zeta4g-auth --version")
  end
end

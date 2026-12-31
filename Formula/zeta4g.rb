# Generated from signed release-manifest.json (v1.9.1). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-base-1.9.1-darwin-aarch64.tar.gz"
      sha256 "bff895e23610d72db4e8495b5f4f149ae2656d13d379c429e78c80ea41ada63f"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-cli-1.9.1-darwin-aarch64.tar.gz"
        sha256 "761b4e55e0ab8dfa79ee1fa11e3adeefbe4d2b9755ad3d82902045df94675791"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-mcp-1.9.1-darwin-aarch64.tar.gz"
        sha256 "0aba53151381792b68d1e6f8ddedcb80bc8188907edf40a3a995221656215e53"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-index-1.9.1-darwin-aarch64.tar.gz"
        sha256 "3ec37a10f0efc3373c9004742e5d7d658d2c322a42f35801f120340e422f889e"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-auth-1.9.1-darwin-aarch64.tar.gz"
        sha256 "2266b7ae02569d4d375dbff3a01236c12afd20d3c192345869ec3f58ec57f136"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-base-1.9.1-linux-aarch64.tar.gz"
      sha256 "e90dd675de2640c827d60f7e59390e1f68d10b68d08abee5edef43b728637648"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-cli-1.9.1-linux-aarch64.tar.gz"
        sha256 "442c50f27cb890d7fcf1269d2292a509e5f5b21a9077f2f854ff9c3667046010"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-mcp-1.9.1-linux-aarch64.tar.gz"
        sha256 "621d6f16947062483007f7d80a9bb2e9522de59c21b882ce8d28c01a374bad29"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-index-1.9.1-linux-aarch64.tar.gz"
        sha256 "5d178611eea93db7d73d03ed0b5c714506484a65a53d61dcf32b87c644c0bbfd"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-auth-1.9.1-linux-aarch64.tar.gz"
        sha256 "ec20d664d087515f6733125396b9faf3ceb9147e4046ecc46ed3ae3a310d4017"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-base-1.9.1-linux-x86_64.tar.gz"
      sha256 "3e0fac97ec1e97400109846536fede538081c8c8cd880d791b849ae04fcc3efb"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-cli-1.9.1-linux-x86_64.tar.gz"
        sha256 "f0291b3129d1b6e8ba06afc20c6f8cdb16916da831c7bc80779eec8e2977aaa0"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-mcp-1.9.1-linux-x86_64.tar.gz"
        sha256 "87f88b863bae1054ad182d3128abc68a2c8715dfdad7b2c2a40bccb0605fbae0"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-index-1.9.1-linux-x86_64.tar.gz"
        sha256 "3ec9edb0d0d35bc560eb10b0dddb2d0a161087c5851a67ed3bcd12c695e4f296"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.9.1/zeta4g-auth-1.9.1-linux-x86_64.tar.gz"
        sha256 "1b70bebea0672404cf78755918847f9917dcd913836487ca6fa54c99e15885a9"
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

# Generated from signed release-manifest.json (v1.3.2). Do not edit manually.
class Zeta4g < Formula
  desc "Graph database server (Base), CLI, MCP bridge, and RAG indexer"
  homepage "https://zeta4.net"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-base-1.3.2-darwin-aarch64.tar.gz"
      sha256 "80f5e7fcba275e2a48701d0cea7572600fda1d4a6d545dbe4325bb6663e822a3"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-cli-1.3.2-darwin-aarch64.tar.gz"
        sha256 "a1730f824fea637234332498dd168523c2997d51766077f63a6f67fa52e6d97f"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-mcp-1.3.2-darwin-aarch64.tar.gz"
        sha256 "0ee406ac005f63f052a6ecef137803570d8c0e1348db1db83642bb20b287c1dc"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-index-1.3.2-darwin-aarch64.tar.gz"
        sha256 "f28aa5e0854dd7064ab5869261aafa84efce7ca71ea5c8745ee26d2f32231cce"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-auth-1.3.2-darwin-aarch64.tar.gz"
        sha256 "a8a150ffbe14db13b8cbf001c125b0821a42077cc9c6355b98226508e812b80a"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-base-1.3.2-linux-aarch64.tar.gz"
      sha256 "e428b966d772151abc300bddbfa0071f9e2f5661feb200ebfb5aeea85b847ebf"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-cli-1.3.2-linux-aarch64.tar.gz"
        sha256 "3ecc9282e084e594abb6c6fc7635e39f890db4351953a3eba6334b160fc19acd"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-mcp-1.3.2-linux-aarch64.tar.gz"
        sha256 "ea95dbbf582167d2c72d002eca23c49e785ef439b5a57e22c649d4bb80973a08"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-index-1.3.2-linux-aarch64.tar.gz"
        sha256 "70c6f04242aa2991e61c2bf2586293b2b66731b19a01aa0798b9f6c413759cec"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-auth-1.3.2-linux-aarch64.tar.gz"
        sha256 "1099f1517e7796655b842999a4ff0f6027a6de2e230615f900fc03b5067ed79a"
      end
    end

    on_intel do
      url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-base-1.3.2-linux-x86_64.tar.gz"
      sha256 "6d2bb7aad686e67dd2376a8f90a2c7823a12418b67705fbfecda27441cb63851"

      resource "z4g" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-cli-1.3.2-linux-x86_64.tar.gz"
        sha256 "5d8772b4890acfae30a849e6f17417caeb25dc7622a53f286c84e1b31d86748e"
      end

      resource "zeta4g-mcp" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-mcp-1.3.2-linux-x86_64.tar.gz"
        sha256 "c349a7cf4210e7be617a935b29b31725ad4915cb64779c0dfaa13d210fcb17e8"
      end

      resource "zeta4g-index" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-index-1.3.2-linux-x86_64.tar.gz"
        sha256 "09a0705a4ab74df0fa20a4ce3cde60cc2ed580d5be6248c43985ee2c9dc6af2e"
      end

      resource "zeta4g-auth" do
        url "https://github.com/zeta4lab/homebrew-tap/releases/download/v1.3.2/zeta4g-auth-1.3.2-linux-x86_64.tar.gz"
        sha256 "901a78e74ec00b53b8f393e597d9a7ab42e80d8fe162d17b82afe344dc3bb217"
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

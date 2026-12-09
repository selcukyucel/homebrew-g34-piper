class G34Piper < Formula
  include Language::Python::Virtualenv

  desc "Delivery workflow support for Codex, GitHub Copilot, and Claude Code"
  homepage "https://github.com/selcukyucel/homebrew-g34-piper"
  url 'https://github.com/selcukyucel/homebrew-g34-piper/releases/download/v0.1.0.dev3/g34-piper-0.1.0.dev3.tar.gz'
  version '0.1.0.dev3'
  sha256 '9924cad05ae7465aa21823d5471447720652c8f046c30c8a903e3d272bb51102'

  depends_on "python@3.13"

  def install
    ENV["PIP_NO_INDEX"] = "1"
    python = Formula["python@3.13"].opt_bin/"python3.13"
    virtualenv_create(libexec, python, system_site_packages: false)
    # A local, checksummed wheel needs no index or Homebrew's newer pip flags.
    system python, "-m", "pip", "--python=#{libexec}/bin/python", "install",
           "--no-index", "--no-deps", "--no-compile", buildpath/'g34_piper-0.1.0.dev3-py3-none-any.whl'
    bin.install_symlink libexec/"bin/g34"
  end

  def caveats
    <<~EOS
      In your project folder, run:
        g34 init . --adapters codex,copilot,claude
        g34 doctor
      For first-use permission dialogs on this Mac, run g34 permissions set ask in that project.
      This preview does not verify native Codex, Copilot, or Claude Code session enforcement.
      Copilot CLI hook-format correction remains necessary.
    EOS
  end

  test do
    assert_match "work", shell_output("#{bin}/g34 --help")
    project = testpath/"project with spaces"
    project.mkpath
    (project/"AGENTS.md").write("# Existing project instructions\n")
    system bin/"g34", "init", project, "--adapters", "codex,copilot,claude"
    assert_match "# Existing project instructions", (project/"AGENTS.md").read
    report = JSON.parse(shell_output("#{bin}/g34 --project '#{project}' doctor"))
    assert_equal true, report.fetch("readiness").fetch("integrity").fetch("ready")
    assert_equal false, report.fetch("readiness").fetch("production").fetch("ready")
  end
end

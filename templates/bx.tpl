# frozen_string_literal: true

class Bx{{VERSIONED_FORMULA_SUFFIX}} < Formula
  homepage "https://github.com/{{REPO}}"
  desc     "Make-like task runner where Bash is the configuration language"

  url      "https://github.com/{{REPO}}/releases/download/v{{VERSION}}/bx_{{VERSION}}.tar.gz"
  sha256   "{{SHA256}}"
  license  "MIT"

  {{KEG_ONLY_OPTION}} # bx@... formula

  def install
    libexec.install("Bashfile", "CHANGELOG.md", "bin", "skills", "src")

    bin.install_symlink("#{libexec}/bin/bx")
    man1.install("man/man1/bx.1")

    bash_completion.install("completions/bash/bx")
    zsh_completion.install("completions/zsh/_bx")
    fish_completion.install("completions/fish/bx.fish")
  end

  def caveats
    <<~CAVEATS
      To let AI agents discover the bx skill, symlink it:
        mkdir -p ~/.agents/skills
        ln -s #{opt_libexec}/skills/bx ~/.agents/skills/bx
    CAVEATS
  end
end

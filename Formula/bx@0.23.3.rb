# frozen_string_literal: true

class BxAT0233 < Formula
  homepage "https://github.com/adrien-bougouin/bx"
  desc     "Make-like task runner where Bash is the configuration language"

  url      "https://github.com/adrien-bougouin/bx/releases/download/v0.23.3/bx_0.23.3.tar.gz"
  sha256   "b8a635afb146a9b087e5464e9b8582abf5742002957dace8201ed088241aa1d3"
  license  "MIT"

  keg_only :versioned_formula # bx@... formula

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

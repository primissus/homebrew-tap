cask "gint" do
  version "1.8.0"

  on_macos do
    on_arm do
      sha256 "1679c6a450ad256808a991f9c152251265c8944237fb26efd553b13819342b8e"
      url "https://github.com/primissus/git-interactive/releases/download/v#{version}/gint_#{version}_darwin_arm64.zip"
      binary "gint_#{version}_darwin_arm64/gint"
    end
    on_intel do
      sha256 "dc0a38add04aff099dc12c20024b25065d90642a67fb8ba72864e5f14edda44c"
      url "https://github.com/primissus/git-interactive/releases/download/v#{version}/gint_#{version}_darwin_amd64.zip"
      binary "gint_#{version}_darwin_amd64/gint"
    end
  end
  on_linux do
    on_arm do
      sha256 "481571e065a4ea0c39a99d54038a28d2f48067cc79263635dc4778f1edac5480"
      url "https://github.com/primissus/git-interactive/releases/download/v#{version}/gint_#{version}_linux_arm64.zip"
      binary "gint_#{version}_linux_arm64/gint"
    end
    on_intel do
      sha256 "323b37e31984221680ef2f0bb9eab3c86c8f8a6708d30fef5b56dcbaeec7f4e3"
      url "https://github.com/primissus/git-interactive/releases/download/v#{version}/gint_#{version}_linux_amd64.zip"
      binary "gint_#{version}_linux_amd64/gint"
    end
  end

  name "gint"
  desc "Interactive TUI wrapping common git operations"
  homepage "https://github.com/primissus/git-interactive"

  livecheck do
    skip "Updated on release."
  end

  depends_on formula: "git"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", staged_path.to_s]
    end
  end

  # No zap stanza required

  caveats <<~EOS
    Optional: install the shell wrapper so `gint worktree` checkout can cd:
      eval "$(gint shell-init zsh)"   # or: gint shell-init bash
  EOS
end

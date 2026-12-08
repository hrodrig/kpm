# kpm terminal demo — run from repository root:
#   make install && PATH="$(go env GOPATH)/bin:$PATH" bash -c "vhs docs/demo.tape"
#
# Prepend GOPATH/bin when invoking vhs so a stale Homebrew (or PATH) binary
# does not shadow the VERSION-built binary from `make install`.
# Use bash -c (not bare vhs from zsh).
#
# Do not record absolute host paths ($HOME, GOPATH, pwd).
#
# Requires: vhs (https://github.com/charmbracelet/vhs), make, Go toolchain.
# Re-record after EVERY VERSION bump — `kpm version` must show the release.

Output docs/demo.gif

Require make

Set Shell "bash"
Env PS1 "\[\e[32m\]$ "
Env PS0 "\[\e[0m\]"
Set FontSize 14
Set Width 960
Set Height 640
Set Padding 20

Enter
Sleep 300ms

# Install VERSION-built binary to GOPATH/bin (go install is quiet)
Type "make install"
Enter
Sleep 2s

# Help
Type "kpm --help"
Enter
Sleep 2s

# Version (ldflags) — MUST match VERSION
Type "kpm version"
Enter
Sleep 1s

# Sample config (offline; truncated)
Type "kpm --print-sample-config | head -n 28"
Enter
Sleep 2s

# Core + notify + MCP
Type "kpm sample --help"
Enter
Sleep 1.5s

Type "kpm backup --help"
Enter
Sleep 1.5s

Type "kpm export --help"
Enter
Sleep 1.5s

Type "kpm notify-test --help"
Enter
Sleep 1.5s

Type "kpm mcp --help"
Enter
Sleep 1.5s

Type "exit"
Enter
Sleep 500ms

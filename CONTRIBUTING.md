# Contributing to ClaudeR

Thanks for your interest in improving ClaudeR. This package has two halves
that often need to be kept in sync:

- The **R package** at the repo root (`R/`, `man/`, `DESCRIPTION`, `NAMESPACE`).
- The **Python MCP bridge** at `clauder-mcp/`, published to PyPI as
  `clauder-mcp`. A legacy single-file copy lives at
  `inst/scripts/persistent_r_mcp.py` for offline / non-uvx installs.

## Reporting bugs and requesting features

Please open an issue at
<https://github.com/kshirazi5/ClaudeR/issues>. For bugs, include:

- Your OS, R version, and (if relevant) Python / `uvx` version.
- The MCP client you're using (Claude Desktop, Claude Code, Codex, Qwen,
  Gemini, Cursor, Ollama, etc.).
- A minimal reproducible example and the exact error message.

## Development setup

```r
# Clone, then from the repo root:
install.packages(c("devtools", "testthat", "roxygen2"))
devtools::install_deps(dependencies = TRUE)
```

If you're working on the Python bridge:

```bash
cd clauder-mcp
pip install -e .
```

## Running checks locally

```r
devtools::document()  # regenerate man/*.Rd from roxygen
devtools::test()      # run testthat tests
devtools::check()     # full R CMD check
```

CI runs `R CMD check` on Ubuntu via `.github/workflows/R-CMD-check.yaml`.

## Pull request conventions

- Keep PRs small and focused; one logical change per PR.
- Update or add a test under `tests/testthat/` when changing behavior.
- Do **not** rename exported functions without a deprecation cycle — this
  package is used from external MCP clients that import names by string.
- Update `CHANGELOG.md` under the `## Unreleased` section for any
  user-visible change.

## Code style

- R: follow tidyverse style for new code; existing files may use other
  conventions and don't need to be reformatted as part of an unrelated PR.
- Python: PEP 8, prefer specific exceptions over bare `except:`.

# Fork changes

Record every deliberate change from upstream here, with the reason.

- Initial fork: cloned at 44ed5538 (2026-12-31), shallow, clean tree.
- Project identity: "Mylo Core" (see NOTICE-MYLO-CORE.md).

- Identity approved as "Mylo Core": distribution name mylo-core, added `mylo` CLI alias alongside hermes/hermes-agent/hermes-acp. Version 1.0.6 unchanged. Internals and banner left as upstream pending a separate rebrand pass.
- Added mylo.ps1: Windows launcher that prints the Mylo Core banner (your art) then runs `mylo` (falls back to `hermes`).
- Deep rename: parser/argparse prog and description now mylo/Mylo Core (hermes_cli/_parser.py, console_engine.py, model_setup_flows.py); optional-dependency self-references renamed from hermes-agent[...] to mylo-core[...]; uv.lock regenerated (337 packages, mylo-core 1.0.6, hermes-agent removed); launcher banner version bumped to 1.0.6.
- Bug fixes from review: renamed the last user-facing "Hermes Agent" strings (chat description in _parser.py, project name example in projects_cmd.py, cli.py docstring); reinstalled so the new metadata is active; verified via `mylo chat --help` and `mylo project create --help`.
- Startup banner wired: hermes_cli/mylo_banner.py generated from mylo.ps1, shown at first interactive start when the terminal is >=110 cols; MYLO_BANNER=0 disables it; /clear and later calls keep the rich banner.
- Packaging: setup.py now allows wheel/sdist builds for mylo-core (guarded by MYLO_CORE_BUILD / MYLO_CORE_BUILD_GUARD); tests/test_packaging_build_guard.py updated with a positive build test.
- Help text sweep: replaced remaining product-name strings across subcommands (pause, peer, backup, import, checkpoints, acp, dashboard, logs, profile, uninstall, webapp, update, console) and parser examples; kept Hermes Cloud, ~/.hermes paths and HERMES_* env vars for compatibility.
- Banner crash fix: added missing colour constants to mylo_banner.py (compact mode raised NameError) and lowered the hook threshold to 60 cols so a compact banner appears on normal terminals; verified 80 cols compact and 120 cols full art, no tracebacks.
- Added scripts/get-mylo.sh: standalone curl|bash bootstrap (detects linux/macos/WSL and amd64/arm64, fails safely, clones to ~/.mylo, venv, pip install -e, links ~/.local/bin/mylo, updates shell rc). Tested: dry-run, placeholder guard, and a real install from the local repo; installed binary reports Mylo Core.

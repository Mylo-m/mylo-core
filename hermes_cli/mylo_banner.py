"""Mylo Core startup banner (blue spectrum)."""
import os
import sys

DEEP = "\033[38;5;27m"
AZURE = "\033[38;5;39m"
ICE = "\033[38;5;51m"
SOFT = "\033[38;5;117m"
WHITE = "\033[38;5;255m"
RESET = "\033[0m"

W = 100


def _line(inner: str, color: str = DEEP) -> str:
    return color + "|" + inner.ljust(W - 2) + "|" + RESET


_ART = [
    "███╗   ███╗  ███████╗ ██╗  ██████╗",
    "████╗ ████║ ██╔════╝ ██║ ██╔═══██╗",
    "██╔████╔██║ ██║  ███╗██║ ██║   ██║",
    "██║╚██╔╝██║ ██║   ██║██║ ██║   ██║",
    "╚═╝     ╚═╝ ╚══════╝╚═╝ ╚═════╝",
]

_LINES = [
    "+" + "-" * (W - 2) + RESET,
    _line(""),
    _line(""),
    _line(_ART[0]),
    _line(_ART[1]),
    _line(_ART[2]),
    _line(_ART[3]),
    _line(_ART[4]),
    _line(""),
    _line("Mylo Core Agent v1.0.6 (2026.12.31) · stable", SOFT),
    _line(""),
    _line("Tools: browser-use, code_execution, file, web_search, image_gen", SOFT),
    _line("Skills: mylo-core, metatron-orchestrator, data-science, devops, security", SOFT),
    _line("Profile: mylo | 4 project skill(s) loaded from this repo", SOFT),
    _line(""),
    _line("Welcome to Mylo Core Agent! Type your message or /help for commands.", WHITE),
    _line(""),
    "+" + "-" * (W - 2) + RESET,
]


def print_mylo_banner(width: int = 120) -> None:
    """Print the Mylo Core start screen (full art at 110+ cols, compact below)."""
    if width >= 110:
        for line in _LINES:
            sys.stdout.write(line + "\n")
    else:
        bar = DEEP + "=" * 58 + RESET
        sys.stdout.write(bar + "\n")
        sys.stdout.write(DEEP + "| " + AZURE + "MYLO CORE" + WHITE + "  v1.0.6  ·  Mylo Core Agent\n")
        sys.stdout.write(DEEP + "| " + SOFT + "Type your message or /help for commands.\n")
        sys.stdout.write(bar + "\n")
    sys.stdout.flush()


def enabled() -> bool:
    return os.environ.get("MYLO_BANNER", "1") != "0"

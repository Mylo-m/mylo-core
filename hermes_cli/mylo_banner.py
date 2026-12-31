"""Mylo Core startup banner (blue spectrum), generated from mylo.ps1."""
import sys

DEEP = "\033[38;5;27m"
AZURE = "\033[38;5;39m"
ICE = "\033[38;5;51m"
SOFT = "\033[38;5;117m"
WHITE = "\033[38;5;255m"
RESET = "\033[0m"

_LINES = ['', '\x1b[38;5;27m+-------------------------------------------------------------------------------------------------------------+\x1b[0m', '\x1b[38;5;27m|                                                                                                             |\x1b[0m', '\x1b[38;5;27m|           \x1b[38;5;51m.---------.            \x1b[38;5;39m███╗   ███╗██╗   ██╗██╗      ██████╗         ██████╗  ██████╗ ██████╗ ███████╗\x1b[38;5;27m |\x1b[0m', "\x1b[38;5;27m|         \x1b[38;5;51m,-'    |    `-.          \x1b[38;5;39m████╗ ████║╚██╗ ██╔╝██║     ██╔═══██╗       ██╔════╝ ██╔═══██╗██╔══██╗██╔════╝\x1b[38;5;27m |\x1b[0m", "\x1b[38;5;27m|       \x1b[38;5;51m,'  \\   /|\\   /  `.        \x1b[38;5;39m██╔████╔██║ ╚████╔╝ ██║     ██║   ██║       ██║      ██║   ██║██████╔╝█████╗   \x1b[38;5;27m |\x1b[0m", '\x1b[38;5;27m|      \x1b[38;5;51m/     \\ / | \\ /     \\       \x1b[38;5;39m██║╚██╔╝██║  ╚██╔╝  ██║     ██║   ██║       ██║      ██║   ██║██╔══██╗██╔══╝   \x1b[38;5;27m |\x1b[0m', '\x1b[38;5;27m|    \x1b[38;5;51m,/       X--*--X       \\.     \x1b[38;5;39m██║ ╚═╝ ██║   ██║   ███████╗╚██████╔╝       ╚██████╗ ╚██████╔╝██║  ██║███████╗\x1b[38;5;27m |\x1b[0m', '\x1b[38;5;27m|   \x1b[38;5;51m/ /\\    / |\\ | /| \\    /\\ \\    \x1b[38;5;39m╚═╝     ╚═╝   ╚═╝   ╚══════╝ ╚═════╝         ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚══════╝\x1b[38;5;27m |\x1b[0m', "\x1b[38;5;27m|   \x1b[38;5;51m|'  \\  /  | \\|/ |  \\  /  `|                                                                               \x1b[38;5;27m|\x1b[0m", '\x1b[38;5;27m|   \x1b[38;5;51m|    \\/   | /|\\ |   \\/    |    \x1b[38;5;255m Mylo Core Agent v1.0.6 (2026.12.31) .................... stable .............\x1b[38;5;27m |\x1b[0m', '\x1b[38;5;27m|   \x1b[38;5;51m|----*----*-*-*-*----*----|    \x1b[38;5;117m Available Tools: browser-use, code_execution, file, ha_call_service,\x1b[38;5;27m        |\x1b[0m', '\x1b[38;5;27m|   \x1b[38;5;51m|    /\\   | \\|/ |   /\\    |    \x1b[38;5;117m                  image_gen, kanban_board, web_search, whisper_transcribe\x1b[38;5;27m       |\x1b[0m', "\x1b[38;5;27m|   \x1b[38;5;51m|'  /  \\  | /|\\ |  /  \\  `|    \x1b[38;5;117m MCP Servers: Found (Looked for /home/ordio/.mylo/profiles/ - run 'mylo mcp test')\x1b[38;5;27m |\x1b[0m", '\x1b[38;5;27m|   \x1b[38;5;51m\\ \\/    \\ |/ | \\| /    \\/ /    \x1b[38;5;117m Available Skills: autonomous-ai-agents: mylo-core, metatron-orchestrator,\x1b[38;5;27m    |\x1b[0m', "\x1b[38;5;27m|    \x1b[38;5;51m`\\       X--*--X       /'                       \x1b[38;5;117m data-science, devops, gaming, security: red-teaming\x1b[38;5;27m      |\x1b[0m", '\x1b[38;5;27m|      \x1b[38;5;51m\\     / \\ | / \\     /       \x1b[38;5;117m Profile: mylo | 4 project skill(s) loaded from this repo\x1b[38;5;27m                     |\x1b[0m', "\x1b[38;5;27m|       \x1b[38;5;51m`.  /   \\|/   \\  ,'                                                                                   \x1b[38;5;27m|\x1b[0m", "\x1b[38;5;27m|         \x1b[38;5;51m`-.    |    .-'          \x1b[38;5;39m Welcome to Mylo Core Agent! Type your message or /help for commands.\x1b[38;5;27m       |\x1b[0m", "\x1b[38;5;27m|            \x1b[38;5;51m`-------'                                                                                        \x1b[38;5;27m|\x1b[0m", '\x1b[38;5;27m|                                                                                                             |\x1b[0m', '\x1b[38;5;27m+-------------------------------------------------------------------------------------------------------------+\x1b[0m']


def print_mylo_banner(width: int = 120) -> None:
    """Print the Mylo Core start screen (full art at 110+ cols, compact below)."""
    if width >= 110:
        for line in _LINES:
            sys.stdout.write(line + "\n")
    else:
        bar = DEEP + "=" * 58 + RESET
        sys.stdout.write(bar + "\n")
        sys.stdout.write(DEEP + "| " + AZURE + "MYLO CORE" + WHITE + "  v1.0.6  ·  Mylo Core Agent" + " " * 30 + DEEP + "|" + RESET + "\n")
        sys.stdout.write(DEEP + "| " + SOFT + "Type your message or /help for commands." + " " * 33 + DEEP + "|" + RESET + "\n")
        sys.stdout.write(bar + "\n")
    sys.stdout.flush()


def enabled() -> bool:
    import os
    return os.environ.get("MYLO_BANNER", "1") != "0"

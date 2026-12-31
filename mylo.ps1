# Mylo Core launcher (Windows PowerShell)
# Clears the screen, prints the Mylo Core banner, then starts the agent.

Clear-Host

# 256-Color ANSI Palette (Blue Spectrum)
$DeepBlue  = "`e[38;5;27m"   # Border
$Azure     = "`e[38;5;39m"   # MYLO CORE Title
$IceCyan   = "`e[38;5;51m"   # Metatron's Cube
$SoftBlue  = "`e[38;5;117m"  # Metadata & Labels
$White     = "`e[38;5;255m"  # Primary Text
$Reset     = "`e[0m"

$Banner = @"
$DeepBlue+-------------------------------------------------------------------------------------------------------------+$Reset
$DeepBlue|                                                                                                             |$Reset
$DeepBlue|           $IceCyan.---------.            $Azure███╗   ███╗██╗   ██╗██╗      ██████╗         ██████╗  ██████╗ ██████╗ ███████╗$DeepBlue |$Reset
$DeepBlue|         $IceCyan,-'    |    `-.          $Azure████╗ ████║╚██╗ ██╔╝██║     ██╔═══██╗       ██╔════╝ ██╔═══██╗██╔══██╗██╔════╝$DeepBlue |$Reset
$DeepBlue|       $IceCyan,'  \\   /|\\   /  `.        $Azure██╔████╔██║ ╚████╔╝ ██║     ██║   ██║       ██║      ██║   ██║██████╔╝█████╗   $DeepBlue |$Reset
$DeepBlue|      $IceCyan/     \\ / | \\ /     \\       $Azure██║╚██╔╝██║  ╚██╔╝  ██║     ██║   ██║       ██║      ██║   ██║██╔══██╗██╔══╝   $DeepBlue |$Reset
$DeepBlue|    $IceCyan,/       X--*--X       \\.     $Azure██║ ╚═╝ ██║   ██║   ███████╗╚██████╔╝       ╚██████╗ ╚██████╔╝██║  ██║███████╗$DeepBlue |$Reset
$DeepBlue|   $IceCyan/ /\\    / |\\ | /| \\    /\\ \\    $Azure╚═╝     ╚═╝   ╚═╝   ╚══════╝ ╚═════╝         ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚══════╝$DeepBlue |$Reset
$DeepBlue|   $IceCyan|'  \\  /  | \\|/ |  \\  /  `|                                                                               $DeepBlue|$Reset
$DeepBlue|   $IceCyan|    \\/   | /|\\ |   \\/    |    $White Mylo Core Agent v1.0.6 (2026.12.31) .................... stable .............$DeepBlue |$Reset
$DeepBlue|   $IceCyan|----*----*-*-*-*----*----|    $SoftBlue Available Tools: browser-use, code_execution, file, ha_call_service,$DeepBlue        |$Reset
$DeepBlue|   $IceCyan|    /\\   | \\|/ |   /\\    |    $SoftBlue                  image_gen, kanban_board, web_search, whisper_transcribe$DeepBlue       |$Reset
$DeepBlue|   $IceCyan|'  /  \\  | /|\\ |  /  \\  `|    $SoftBlue MCP Servers: Found (Looked for /home/ordio/.mylo/profiles/ - run 'mylo mcp test')$DeepBlue |$Reset
$DeepBlue|   $IceCyan\\ \\/    \\ |/ | \\| /    \\/ /    $SoftBlue Available Skills: autonomous-ai-agents: mylo-core, metatron-orchestrator,$DeepBlue    |$Reset
$DeepBlue|    $IceCyan`\\       X--*--X       /'                       $SoftBlue data-science, devops, gaming, security: red-teaming$DeepBlue      |$Reset
$DeepBlue|      $IceCyan\\     / \\ | / \\     /       $SoftBlue Profile: mylo | 4 project skill(s) loaded from this repo$DeepBlue                     |$Reset
$DeepBlue|       $IceCyan`.  /   \\|/   \\  ,'                                                                                   $DeepBlue|$Reset
$DeepBlue|         $IceCyan`-.    |    .-'          $Azure Welcome to Mylo Core Agent! Type your message or /help for commands.$DeepBlue       |$Reset
$DeepBlue|            $IceCyan`-------'                                                                                        $DeepBlue|$Reset
$DeepBlue|                                                                                                             |$Reset
$DeepBlue+-------------------------------------------------------------------------------------------------------------+$Reset
"@

Write-Host $Banner

$exe = if (Get-Command mylo -ErrorAction SilentlyContinue) { "mylo" } else { "hermes" }
& $exe @args
exit $LASTEXITCODE
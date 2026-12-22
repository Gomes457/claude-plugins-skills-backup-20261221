# Evidence capture with REA

REA is provided by the `reverse-engineer-anything` skill and the `rea` MCP server.
Read that skill before the first REA call; its tool list and schemas are the
source of truth. The tool names below were present in the installed REA build this
ecosystem was written against; confirm they exist in your session before use.

## Authorized targets only

Use REA on: the user's own builds, open-source games, or targets the user has
explicit permission to analyse. Never on third-party commercial game binaries for
the purpose of rebuilding them (class C).

## Useful REA tools by target type

| Target | Tools (verify in session) | What you get |
|---|---|---|
| Web / HTML5 game the user owns | `capture_browser_scenario`, `analyze_web_bundle`, `analyze_javascript_application`, `capture_web_screenshot`, `compare_web_screenshots` | Runtime traces, bundle structure, screenshot diffs |
| Native desktop build (own) | `capture_process_scenario`, `capture_native_ui_scenario`, `binary_overview` | Process behaviour, UI states |
| Unity Mono / .NET build (own) | `inspect_managed_artifact`, `inspect_managed_members`, `compare_managed_members` | Type/member layout for porting |
| Android build (own) | `inspect_android_package`, `capture_adb_screen`, `read_adb_logcat` | Package structure, device screenshots, logs |
| Rebuild verification | `build_reconstruction_obligation_ledger`, `evaluate_reconstruction_coverage`, `verify_reconstruction` | Typed list of behaviours to match and coverage of them |

REA's own caveat applies: `verify_reconstruction` passes only the declared,
comparable claims — never treat it as proof of global equivalence.

## Without REA

- Screen recording of the user's play session + input log (OBS, or the engine's
  built-in recorder).
- Frame extraction with ffmpeg; measure positions in an image viewer or a small
  script that tracks a colour blob across frames.
- For web games you own: browser devtools performance trace and console logging.

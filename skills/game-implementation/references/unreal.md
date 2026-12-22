# Unreal / C++

Docs: https://dev.epicgames.com/documentation/en-us/unreal-engine (pick the version
in `<Project>.uproject` → `EngineAssociation`).

## Detection

- `.uproject` → `EngineAssociation` (e.g. `5.4`), `Modules`, `Plugins`.
- `Source/<Module>/<Module>.Build.cs` → module dependencies (add
  `EnhancedInput` when using Enhanced Input).
- Blueprint-only projects have no `Source/`; adding C++ requires generating project
  files and a compiler toolchain — confirm with the user.

## Conventions

- Gameplay framework: `AGameModeBase` (rules, server-side), `AGameStateBase`
  (match state, score), `APlayerController` (input), `APawn`/`ACharacter`,
  `APlayerState` (per-player score).
- Core rules in plain C++ / `UObject` classes for automation testing.
- Tunables in `UDataAsset` or `UPROPERTY(EditDefaultsOnly)` defaults exposed to
  designers; reference spec row ids in tooltips.
- `UPROPERTY()` on every `UObject*` member to keep it GC-safe; prefer
  `TObjectPtr<>` in UE5.
- Tick only what must tick (`PrimaryActorTick.bCanEverTick = false` by default);
  timers via `FTimerManager`.
- `UCharacterMovementComponent` holds walk speed, jump Z velocity, gravity scale,
  air control, braking — map spec values there (units: cm, cm/s).

## Input

Enhanced Input: `UInputAction` + `UInputMappingContext`, added in the
`APlayerController` via `UEnhancedInputLocalPlayerSubsystem`.

## Camera / UI / animation

`USpringArmComponent` + `UCameraComponent` (lag speed ≈ damping). UMG widgets
for HUD/menus. Animation Blueprints driven by state from the pawn.

## Testing

Automation tests and Functional Tests; see
[test-runners.md](../../game-qa/references/test-runners.md).

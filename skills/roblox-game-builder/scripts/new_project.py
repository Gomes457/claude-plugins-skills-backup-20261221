"""Create a new Roblox game project from the starter template.

    python new_project.py <target-folder> <game-slug> [--brief path/to/GAME_BRIEF.md]

  * copies templates/starter to <target-folder> (which must not exist or be empty)
  * replaces __GAME_SLUG__ (the Rojo project name)
  * copies GAME_BRIEF.md / REVIEW_NOTES.md / AGENT_RULES.md templates into docs/ (or the brief you pass)

Then, in the new folder:  rokit install   ->   bash tools/check_all.sh
"""
import argparse
import pathlib
import re
import shutil
import sys

HERE = pathlib.Path(__file__).resolve().parent
SKILL = HERE.parent
STARTER = SKILL / "templates" / "starter"
DOCS = SKILL / "templates"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("target")
    parser.add_argument("slug", help="short project name, letters/digits/dashes, e.g. penguin-launch")
    parser.add_argument("--brief", help="an already written GAME_BRIEF.md to copy into docs/")
    args = parser.parse_args()

    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_-]{1,40}", args.slug):
        print("slug must be 2-41 letters, digits, dashes or underscores", file=sys.stderr)
        return 2

    target = pathlib.Path(args.target).resolve()
    if target.exists() and any(target.iterdir()):
        print(f"{target} is not empty; pick a new folder", file=sys.stderr)
        return 2

    shutil.copytree(STARTER, target, dirs_exist_ok=True)

    for path in target.rglob("*"):
        if path.is_file() and path.suffix in {".json", ".luau", ".md", ".toml", ".sh"}:
            text = path.read_text(encoding="utf-8")
            if "__GAME_SLUG__" in text:
                path.write_text(text.replace("__GAME_SLUG__", args.slug), encoding="utf-8", newline="")

    docs = target / "docs"
    docs.mkdir(exist_ok=True)
    for name in ("GAME_BRIEF.md", "REVIEW_NOTES.md", "AGENT_RULES.md"):
        source = DOCS / name
        if name == "GAME_BRIEF.md" and args.brief:
            source = pathlib.Path(args.brief)
        if source.exists():
            shutil.copy2(source, docs / name)

    print(f"Created {target}")
    print("Next: cd into it, run `rokit install`, then `bash tools/check_all.sh` (should print ALL CHECKS PASSED).")
    return 0


if __name__ == "__main__":
    sys.exit(main())

from __future__ import annotations

from pathlib import Path
import re
import sys


ROOT = Path(__file__).resolve().parents[1]

REQUIRED = [
    ROOT / "README.md",
    ROOT / "prompts" / "super-schema-system-prompt.md",
    ROOT / "docs" / "command-reference.md",
    ROOT / "docs" / "index.html",
    ROOT / ".github" / "workflows" / "ci.yml",
    ROOT / ".github" / "workflows" / "pages.yml",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "README.md",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "schema" / "01_platform.sql",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "schema" / "02_catalog.sql",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "schema" / "03_execution.sql",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "schema" / "04_analytics.sql",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "seed.sql",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "ui" / "index.html",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "ui" / "app.js",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "ui" / "styles.css",
    ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "variations" / "comparison.html",
]

TEXT_EXTENSIONS = {".md", ".txt", ".py", ".html", ".css", ".js", ".sql", ".yml", ".yaml", ".mermaid"}
LEGACY_NAME = "git" + "-s"


def fail(message: str) -> None:
    print(f"FAIL: {message}")
    sys.exit(1)


def assert_required() -> None:
    missing = [str(path.relative_to(ROOT)) for path in REQUIRED if not path.exists()]
    if missing:
      fail(f"Missing required files: {', '.join(missing)}")


def scan_for_legacy_name() -> None:
    offenders: list[str] = []
    for path in ROOT.rglob("*"):
        if path.suffix.lower() not in TEXT_EXTENSIONS or not path.is_file():
            continue
        text = path.read_text(encoding="utf-8")
        if LEGACY_NAME in text.lower():
            offenders.append(str(path.relative_to(ROOT)))
    if offenders:
        fail(f"Found legacy command naming in: {', '.join(offenders)}")


def assert_schema_density() -> None:
    schema_paths = sorted((ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "schema").glob("*.sql"))
    sql_text = "\n".join(path.read_text(encoding="utf-8") for path in schema_paths)
    table_count = len(re.findall(r"CREATE TABLE IF NOT EXISTS", sql_text))
    comment_count = len(re.findall(r"-- [a-z0-9_]+:", sql_text))
    if table_count < 15:
        fail(f"Expected at least 15 tables, found {table_count}")
    if comment_count < 100:
        fail(f"Expected at least 100 field comments, found {comment_count}")


def assert_variations() -> None:
    variation_dirs = [path for path in (ROOT / "docs" / "showcase" / "llm-hardware-benchmarking" / "super-schema-output" / "variations").iterdir() if path.is_dir() and path.name.startswith("v")]
    if len(variation_dirs) < 3:
        fail(f"Expected at least 3 variations, found {len(variation_dirs)}")


def assert_prompt_contract() -> None:
    prompt = (ROOT / "prompts" / "super-schema-system-prompt.md").read_text(encoding="utf-8")
    required_tokens = [
        "/super-schema",
        "--variations N",
        "--db postgres|sqlite|mysql",
        "--ui tailwind|shadcn|plain",
        "--github user/repo",
        "--no-seed",
        "--iterate",
        "under 60 seconds",
    ]
    missing = [token for token in required_tokens if token not in prompt]
    if missing:
        fail(f"Prompt is missing required contract tokens: {', '.join(missing)}")


def main() -> None:
    assert_required()
    scan_for_legacy_name()
    assert_schema_density()
    assert_variations()
    assert_prompt_contract()
    print("Validation passed.")


if __name__ == "__main__":
    main()

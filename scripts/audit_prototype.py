from html.parser import HTMLParser
from pathlib import Path
import sys
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
errors = []


class PageAudit(HTMLParser):
    def __init__(self, path):
        super().__init__(convert_charrefs=True)
        self.path = path
        self.ids = set()
        self.label_depth = 0
        self.label_for = set()
        self.controls = []
        self.links = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            value = attrs["id"]
            if value in self.ids:
                errors.append(f"{self.path}: duplicate id: {value}")
            self.ids.add(value)
        if tag == "label":
            self.label_depth += 1
            if attrs.get("for"):
                self.label_for.add(attrs["for"])
        if tag in {"input", "select", "textarea"}:
            if tag == "input" and attrs.get("type", "").lower() in {
                "hidden", "submit", "button", "reset", "image"
            }:
                pass
            else:
                self.controls.append((
                    attrs.get("id"),
                    bool(attrs.get("aria-label") or attrs.get("aria-labelledby") or attrs.get("title")),
                    self.label_depth > 0,
                ))
        for key in ("href", "src"):
            value = attrs.get(key)
            if value:
                self.links.append(value)

    def handle_endtag(self, tag):
        if tag == "label" and self.label_depth:
            self.label_depth -= 1


def check_page(path):
    parser = PageAudit(path.relative_to(ROOT))
    try:
        parser.feed(path.read_text(encoding="utf-8"))
        parser.close()
    except Exception as exc:
        errors.append(f"{path}: HTML parse error: {exc}")
        return

    for control_id, named, wrapped in parser.controls:
        if not (named or wrapped or (control_id and control_id in parser.label_for)):
            errors.append(
                f"{path.relative_to(ROOT)}: form control has no accessible name "
                f"(id={control_id!r})"
            )

    for raw in parser.links:
        value = raw.strip()
        if not value or value.startswith((
            "#", "http://", "https://", "mailto:", "tel:", "data:", "javascript:"
        )):
            continue
        parts = urlsplit(value)
        target = unquote(parts.path)
        if not target:
            continue
        candidate = (path.parent / target).resolve()
        try:
            candidate.relative_to(ROOT.resolve())
        except ValueError:
            errors.append(f"{path.relative_to(ROOT)}: link escapes repository: {value}")
            continue
        if not candidate.exists():
            errors.append(f"{path.relative_to(ROOT)}: missing local link/asset: {value}")


pages = sorted(ROOT.rglob("*.html"))
if not pages:
    errors.append("No HTML pages found.")

for page in pages:
    check_page(page)

if errors:
    print("\\n".join(f"ERROR: {item}" for item in errors))
    sys.exit(1)

print(
    f"Prototype audit passed: {len(pages)} HTML pages checked for duplicate IDs, "
    "accessible form names, and local links."
)

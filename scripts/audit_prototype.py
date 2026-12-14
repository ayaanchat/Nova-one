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
        self.has_language = False
        self.has_viewport = False
        self.has_title = False

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "html":
            self.has_language = bool(attrs.get("lang", "").strip())
        if tag == "title":
            self.has_title = True
        if tag == "meta" and attrs.get("name", "").lower() == "viewport":
            self.has_viewport = bool(attrs.get("content", "").strip())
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
        if tag == "img" and "alt" not in attrs:
            errors.append(f"{self.path}: image is missing an alt attribute")
        if tag == "a" and attrs.get("target", "").lower() == "_blank":
            rel = set(attrs.get("rel", "").lower().split())
            if not {"noopener", "noreferrer"}.issubset(rel):
                errors.append(
                    f"{self.path}: target=_blank link should include rel=noopener noreferrer"
                )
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

    relative = path.relative_to(ROOT)
    if not parser.has_language:
        errors.append(f"{relative}: html element is missing a lang attribute")
    if not parser.has_viewport:
        errors.append(f"{relative}: responsive viewport meta tag is missing")
    if not parser.has_title:
        errors.append(f"{relative}: title element is missing")

    for control_id, named, wrapped in parser.controls:
        if not (named or wrapped or (control_id and control_id in parser.label_for)):
            errors.append(
                f"{relative}: form control has no accessible name (id={control_id!r})"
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
            errors.append(f"{relative}: link escapes repository: {value}")
            continue
        if not candidate.exists():
            errors.append(f"{relative}: missing local link/asset: {value}")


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
    "accessible form names, image alt attributes, document metadata, safe new-tab "
    "links, and local links."
)

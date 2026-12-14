from html.parser import HTMLParser
from pathlib import Path
import json
import re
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
        self.manifests = []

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
        if tag == "link" and attrs.get("rel", "").lower() == "manifest" and attrs.get("href"):
            self.manifests.append(attrs["href"])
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



def check_pwa():
    """Validate local web app manifests and every service-worker precache entry."""
    service_worker = ROOT / "service-worker.js"
    if not service_worker.exists():
        errors.append("Missing service-worker.js")
        return

    source = service_worker.read_text(encoding="utf-8")
    match = re.search(r"const\\s+APP_SHELL\\s*=\\s*(\\[[\\s\\S]*?\\])\\s*;", source)
    if not match:
        errors.append("service-worker.js: APP_SHELL array not found")
        return
    try:
        app_shell = json.loads(match.group(1))
    except json.JSONDecodeError as exc:
        errors.append(f"service-worker.js: APP_SHELL is not valid JSON: {exc}")
        return

    for raw in app_shell:
        parts = urlsplit(raw)
        if parts.scheme or parts.netloc or raw.startswith(("#", "data:")):
            continue
        target = unquote(parts.path)
        if not target:
            target = "."
        candidate = (ROOT / target).resolve()
        try:
            candidate.relative_to(ROOT.resolve())
        except ValueError:
            errors.append(f"service-worker.js: precache path escapes repository: {raw}")
            continue
        if not candidate.exists():
            errors.append(f"service-worker.js: missing precache asset: {raw}")

    for page in sorted(ROOT.rglob("*.html")):
        try:
            parser = PageAudit(page.relative_to(ROOT))
            parser.feed(page.read_text(encoding="utf-8"))
            parser.close()
        except Exception as exc:
            errors.append(f"{page}: manifest parse error: {exc}")
            continue
        for raw in parser.manifests:
            parts = urlsplit(raw)
            if parts.scheme or parts.netloc:
                continue
            target = unquote(parts.path) or "."
            candidate = (page.parent / target).resolve()
            try:
                candidate.relative_to(ROOT.resolve())
            except ValueError:
                errors.append(f"{page.relative_to(ROOT)}: manifest path escapes repository: {raw}")
                continue
            if not candidate.is_file():
                errors.append(f"{page.relative_to(ROOT)}: missing web app manifest: {raw}")
                continue
            try:
                manifest = json.loads(candidate.read_text(encoding="utf-8"))
                start_url = manifest.get("start_url", "./")
                start_path = unquote(urlsplit(start_url).path) or "."
                start_target = (candidate.parent / start_path).resolve()
                start_target.relative_to(ROOT.resolve())
                if not start_target.exists():
                    errors.append(
                        f"{page.relative_to(ROOT)}: manifest start_url does not exist: {start_url}"
                    )
            except (json.JSONDecodeError, AttributeError, ValueError) as exc:
                errors.append(f"{page.relative_to(ROOT)}: invalid web app manifest: {exc}")

pages = sorted(ROOT.rglob("*.html"))
if not pages:
    errors.append("No HTML pages found.")

for page in pages:
    check_page(page)

check_pwa()

if errors:
    print("\n".join(f"ERROR: {item}" for item in errors))
    sys.exit(1)

print(
    f"Prototype audit passed: {len(pages)} HTML pages checked for duplicate IDs, "
    "accessible form names, and local links."
)

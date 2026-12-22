#!/usr/bin/env python3
"""Small dependency-free smoke checks for the NOVA ONE static website."""
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlparse
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = ("index.html", "study.html", "404.html", "manifest.webmanifest", "service-worker.js", "icon.svg")
STUDY_CONTROLS = (
    "level", "board", "subject", "language", "question", "prepare",
    "promptBox", "prompt", "copy", "quizResult", "studyProgress",
    "markStudy", "exportProgress", "clearProgress",
)


class PageParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = set()
        self.id_counts = Counter()
        self.links = []
        self.lang = None
        self.viewport = False

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "html":
            self.lang = attrs.get("lang")
        if tag == "meta" and attrs.get("name", "").lower() == "viewport":
            self.viewport = True
        if attrs.get("id"):
            self.ids.add(attrs["id"])
            self.id_counts[attrs["id"]] += 1
        for attr in ("href", "src"):
            if attrs.get(attr):
                self.links.append((attrs[attr], tag, attr))


errors = []
for name in REQUIRED:
    if not (ROOT / name).is_file():
        errors.append(f"आवश्यक फ़ाइल नहीं मिली: {name}")

for page in ROOT.glob("*.html"):
    content = page.read_text(encoding="utf-8")
    parser = PageParser()
    parser.feed(content)
    if not parser.lang:
        errors.append(f"{page.name}: HTML भाषा (lang) निर्धारित नहीं है")
    if not parser.viewport:
        errors.append(f"{page.name}: मोबाइल viewport meta tag नहीं मिला")
    for element_id, count in parser.id_counts.items():
        if count > 1:
            errors.append(f"{page.name}: id दोहराया गया है: {element_id}")
    for value, tag, attr in parser.links:
        parsed = urlparse(value)
        if parsed.scheme or parsed.netloc or value.startswith(("#", "data:", "mailto:", "tel:", "javascript:")):
            continue
        target = (page.parent / parsed.path).resolve()
        # A relative directory URL such as "./" resolves to its index page.
        if target.is_dir():
            target = target / "index.html"
        if not target.is_file():
            errors.append(f"{page.name}: {tag} {attr} का स्थानीय लक्ष्य नहीं मिला: {value}")
        elif parsed.fragment and target.suffix.lower() == ".html":
            target_parser = PageParser()
            target_parser.feed(target.read_text(encoding="utf-8"))
            if parsed.fragment not in target_parser.ids:
                errors.append(f"{page.name}: #{parsed.fragment} एंकर {value} में नहीं मिला")

study_path = ROOT / "study.html"
if study_path.is_file():
    study_parser = PageParser()
    study_parser.feed(study_path.read_text(encoding="utf-8"))
    for element_id in STUDY_CONTROLS:
        if element_id not in study_parser.ids:
            errors.append(f"study.html: जरूरी अध्ययन सुविधा का element नहीं मिला: {element_id}")

# Guard against accidentally committing common secret/API-key patterns.
for path in (ROOT / "index.html", ROOT / "study.html", ROOT / "service-worker.js"):
    if path.is_file():
        content = path.read_text(encoding="utf-8")
        if re.search(r"\bsk-[A-Za-z0-9_-]{20,}\b|AIza[0-9A-Za-z_-]{30,}", content):
            errors.append(f"{path.name}: संभावित API key/secret मिला; इसे सार्वजनिक फ़ाइल में न रखें")

if errors:
    print("NOVA ONE जाँच असफल:")
    for error in errors:
        print(" - " + error)
    sys.exit(1)

print("NOVA ONE जाँच सफल: आवश्यक फ़ाइलें, मोबाइल viewport, स्थानीय लिंक, अद्वितीय IDs और अध्ययन डेस्क नियंत्रण ठीक हैं।")

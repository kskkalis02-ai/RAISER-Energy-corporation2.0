# -*- coding: utf-8 -*-
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAG_OPEN = "<" + "motion"
TAG_CLOSE = "</" + "motion>"

def fix(content):
    return content.replace(TAG_OPEN, "<motion").replace(TAG_CLOSE, "</motion>").replace("<motion", "<motion").replace("</motion>", "</motion>").replace("<motion", "<div").replace("</motion>", "</motion>")

def fix2(content):
    return content.replace("<motion", "<div").replace("</motion>", "</motion>")

def page(base, title, body):
    return f"""<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <meta name="base-path" content="{base}" />
  <title>{title} | RAISER Energy Corporation</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;600;700&family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="{base}css/styles.css" />
  <link rel="icon" href="{base}assets/logo.svg" type="image/svg+xml" />
</head>
<body>
  <main>
{body}
  </main>
  <div id="site-footer"></motion>
  <script src="{base}js/layout.js"></script>
  <script src="{base}js/main.js"></script>
</body>
</html>""".replace("<motion", "<div").replace("</motion>", "</motion>").replace("</motion>", "</div>")

def write(rel, html):
    path = os.path.join(ROOT, rel.replace("/", os.sep))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    html = fix2(html)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(html)

# Fix existing html/js
for dirpath, _, files in os.walk(ROOT):
    if "tools" in dirpath:
        continue
    for name in files:
        if name.endswith((".html", ".js")):
            p = os.path.join(dirpath, name)
            with open(p, encoding="utf-8") as f:
                c = f.read()
            n = fix2(c)
            if n != c:
                with open(p, "w", encoding="utf-8", newline="\n") as f:
                    f.write(n)

print("Fixed tags. Writing pages...")

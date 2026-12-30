#!/usr/bin/env python3
"""Generate lightweight HTML redirect pages preserving first-edition chapter URLs."""

import os
import sys

LEGACY_REDIRECTS = {
    "01-introduction.html": "/c/00-preface.html",
    "02-ground-rules.html": "/c/01-ground-rules.html",
    "03-00-form-intro.html": "/c/02-delivery.html",
    "03-01-charisma.html": "/c/02-delivery.html#charisma",
    "03-02-sound.html": "/c/02-delivery.html#vocal-delivery-and-sound",
    "03-03-organization.html": "/c/03-organization.html",
    "04-00-arguments-intro.html": "/c/04-arguments.html",
    "04-01-arguments.html": "/c/04-arguments.html",
    "05-00-macroarguments-intro.html": "/c/05-disadvantage.html",
    "05-01-disadvantage.html": "/c/05-disadvantage.html",
    "05-02-affirmative.html": "/c/06-affirmative.html",
    "05-03-counterplan.html": "/c/07-counterplan.html",
    "05-04-topicality.html": "/c/08-topicality-and-theory.html",
    "05-05-theory.html": "/c/08-topicality-and-theory.html#theory",
    "05-06-kritik.html": "/c/09-kritik.html",
    "06-research.html": "/c/10-research.html",
    "07-strategy.html": "/c/12-games-of-debate.html",
    "08-conclusion.html": "/c/14-mastery.html",
    "09-goals.html": "/c/14-mastery.html#setting-clear-goals-the-six-levels-of-improvement",
    "XX-glossary.html": "/c/15-glossary.html",
    "ZZ-appendices.html": "/c/14-mastery.html#why-debate-intuition-matters",
}

TEMPLATE = """<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta http-equiv="refresh" content="0; url={dst}" />
  <link rel="canonical" href="https://lddebatebook.com{dst}" />
  <title>Redirecting…</title>
</head>
<body>
  <p>This chapter has moved to <a href="{dst}">{dst}</a>.</p>
</body>
</html>
"""


def main() -> None:
    out_dir = sys.argv[1] if len(sys.argv) > 1 else "build/html/c"
    os.makedirs(out_dir, exist_ok=True)
    for src, dst in LEGACY_REDIRECTS.items():
        with open(os.path.join(out_dir, src), "w", encoding="utf-8") as f:
            f.write(TEMPLATE.format(dst=dst))
    print(f"Generated {len(LEGACY_REDIRECTS)} legacy URL redirects in {out_dir}.")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Rewrite web chapter links (/c/*.html) into internal Pandoc anchors for whole-book builds."""

import re
import sys

CHAPTER_IDS = {
    "00-preface.html": "preface-introduction",
    "01-ground-rules.html": "the-ground-rules-of-lincoln-douglas",
    "02-delivery.html": "charisma-vocal-delivery",
    "03-organization.html": "organization-flowing",
    "04-arguments.html": "micro-arguments",
    "05-disadvantage.html": "the-disadvantage",
    "06-affirmative.html": "the-affirmative",
    "07-counterplan.html": "the-counterplan",
    "08-topicality-and-theory.html": "topicality-theory",
    "09-kritik.html": "the-kritik",
    "10-research.html": "research-evidence-ethics",
    "11-argument-resolution.html": "argument-resolution-clash",
    "12-games-of-debate.html": "the-three-games-of-debate",
    "13-strategy.html": "topic-round-strategy",
    "14-mastery.html": "mastery-goals-intuition-practice",
    "15-glossary.html": "glossary",
}


def replace_link(match: re.Match) -> str:
    filename = match.group(1)
    fragment = match.group(2)
    if fragment:
        return f"({fragment})"
    anchor = CHAPTER_IDS.get(filename)
    if anchor:
        return f"(#{anchor})"
    return match.group(0)


def main() -> None:
    text = sys.stdin.read()
    text = re.sub(r"\(/c/([a-z0-9-]+\.html)(#[a-z0-9-]+)?\)", replace_link, text)
    sys.stdout.write(text)


if __name__ == "__main__":
    main()

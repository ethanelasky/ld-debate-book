# Lincoln-Douglas Debate from First Principles

An open-access textbook covering the fundamentals and strategy of national-circuit Lincoln-Douglas debate, by **Ethan Nathaniel Elasky**.

- **Read online:** [lddebatebook.com](https://lddebatebook.com)
- **Download:** [PDF](https://lddebatebook.com/book.pdf) · [EPUB](https://lddebatebook.com/book.epub)

## Table of Contents

- **Foundations:** Preface & Introduction · 1. The Ground Rules of Lincoln-Douglas
- **Part I — Form & Delivery:** 2. Charisma & Vocal Delivery · 3. Organization & Flowing
- **Part II — Argumentation:** 4. Micro-Arguments · 5. The Disadvantage · 6. The Affirmative · 7. The Counterplan · 8. Topicality & Theory · 9. The Kritik
- **Part III — Research & Resolution:** 10. Research & Evidence Ethics · 11. Argument Resolution & Clash
- **Part IV — Strategy & Mastery:** 12. The Three Games of Debate · 13. Topic & Round Strategy · 14. Mastery: Goals, Intuition & Practice
- **Reference:** Glossary

## Building Locally

Requires [Pandoc](https://pandoc.org/) and `make` (plus XeLaTeX for PDF builds):

```sh
make html files   # Build the web site into build/html/
make epub         # Build build/epub/book.epub
make pdf          # Build build/pdf/book.pdf (requires xelatex)
make all files    # Build all formats
```

To preview the site locally:

```sh
python3 -m http.server --directory build/html 8000
```

## Citation

```bibtex
@book{elasky2025lddebate,
  author    = {Ethan Nathaniel Elasky},
  title     = {Lincoln-Douglas Debate from First Principles},
  year      = {2025},
  publisher = {Online},
  url       = {https://lddebatebook.com}
}
```

## License

- Build tooling and templates (`Makefile`, `templates/`): [MIT License](LICENSE-code.md)
- Book text (`chapters/`): [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)](LICENSE-content.md)

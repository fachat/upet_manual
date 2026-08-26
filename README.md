# Manual Publishing (GitHub Pages)

This repository is configured to export and publish a manual to GitHub Pages.

## Files

- `index.adoc`: Manual source in AsciiDoc format.
- `Makefile`: Local export commands.
- `.github/workflows/github-pages.yml`: CI workflow that builds and deploys to GitHub Pages.

## Local build

Install Asciidoctor, then run:

```bash
make html
```

Generated output will be in `build/index.html`.

## GitHub Pages deployment

1. Push this repository to GitHub.
2. In repository settings, open **Pages**.
3. Under **Build and deployment**, select **Source: GitHub Actions**.
4. Push to `main` (or run the workflow manually).

The workflow publishes the generated HTML to GitHub Pages.
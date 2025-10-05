# Deploy to GitHub Pages - Prepared package

This package was processed to be **ready for deployment on GitHub Pages**.

## What I changed automatically
- Moved `index.html` to project root (if it was inside a subfolder).
- Converted site-root-leading paths like `src="/...` or `href="/...` to relative paths `./...` to work on repository pages.
- Replaced local `file://` and Windows absolute paths when possible.
- Added `404.html` with a simple redirect script to support SPAs on GitHub Pages.
- Added `.nojekyll` to prevent GitHub Pages from ignoring files/folders starting with `_`.
- Included this README and a `deploy.sh` to help with quick deployment.

If anything looks broken (images not loading, external resources requiring API keys), check the **assets paths** and external links.

## Quick manual steps (GitHub website)
1. Create a new repository on GitHub (e.g., `your-username/web-concierge`).
2. Upload the contents of this ZIP to the repository root (use drag & drop on the GitHub web UI).
3. In the repository, go to **Settings → Pages**.
   - Under **Source**, select **Branch: main** (or `gh-pages`) and folder `/ (root)`.
   - Save. GitHub will publish at: `https://<your-username>.github.io/<repo-name>/`
4. Wait a minute and visit the URL.

## Quick terminal steps (recommended)
Run these commands in your terminal (requires `git` and GitHub account configured):

```bash
# from inside the unzipped project root
git init
git add .
git commit -m "Initial commit - prepared for GitHub Pages"
git branch -M main
git remote add origin git@github.com:YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

Then enable Pages in Settings → Pages as described above.

## Automated helper: deploy.sh
You can use the included `deploy.sh` to initialize a repo locally and push to a remote (edit the remote URL):
```bash
chmod +x deploy.sh
./deploy.sh git@github.com:YOUR_USERNAME/YOUR_REPO.git
```
The script will:
- init git if needed
- add, commit and push to `main`

## Notes
- If your repo will be served at `https://<username>.github.io` (special repo name), leading-slash paths could work; otherwise the conversion to relative paths is safer.
- If your project requires server-side features (APIs, DB), GitHub Pages alone won't be enough.


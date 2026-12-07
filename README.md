# Memphis Sports Stories (website)

A simple website with all story photos in order. No build step, no frameworks: just HTML, CSS and images.

## What is in this folder

```
index.html   the page (all text, captions, order of the stories)
style.css    the design (colors, layout, dark mode)
deploy.sh    optional script that does the GitHub steps for you
images/      all photos, numbered by story (01-..., 02-..., 03-...)
```

Story order on the page: 1 Kansas City (Sept 16), 2 Missouri State (Oct 15), 3 Charlotte live posts (Oct 28), 4 LeMoyne-Owen (Nov 2), 5 Hana Haden feature (Nov 20).

---

## How to create the GitHub page again

### Option A: in the browser (no terminal, easiest)

1. Log in at https://github.com. Click **+** (top right) > **New repository**.
2. Repository name: `memphis-stories`. Set it to **Public**. Click **Create repository**.
3. On the empty repo page click **uploading an existing file**.
4. Drag in `index.html`, `style.css` and the whole `images` folder (drag the folder itself so the file paths stay `images/...`). Click **Commit changes**.
5. Go to **Settings > Pages**. Under "Build and deployment" choose **Deploy from a branch**, pick branch **main** and folder **/ (root)**, click **Save**.
6. Wait about 1 minute. Your site is at `https://YOUR-USERNAME.github.io/memphis-stories/`.

### Option B: with the script (fastest once set up)

1. Install git and the GitHub CLI (https://cli.github.com).
2. Log in once: `gh auth login`
3. Open a terminal in this folder and run: `bash deploy.sh`
   (or `bash deploy.sh another-name` to use a different repo name).

The script creates the repo, uploads everything and switches on GitHub Pages.

---

## How to change things later

- **Fix a caption or headline:** open `index.html` on GitHub, click the pencil icon, edit, click **Commit changes**. The site updates in about a minute.
- **Add a new story:** copy one `<section class="story"> ... </section>` block in `index.html`, change the text, add a matching link in the `<nav>` at the top, and upload the new photos to `images/`.
- **Add or replace a photo:** in the repo open `images/` > **Add file** > **Upload files**. Keep the file name in `index.html` identical to the file you upload.
- **With the script:** change files on your computer and run `bash deploy.sh` again. It pushes only the changes.

## If something does not work

- Page shows 404: Pages is not on yet. Check Settings > Pages, wait 1 to 2 minutes.
- Images missing: the `images` folder must sit next to `index.html`, and file names are case sensitive.
- Page looks unstyled: `style.css` must be in the same folder as `index.html`.

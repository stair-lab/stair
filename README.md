# STAIR lab website

A small Jekyll site. Content lives in `_data/`; you rarely need to touch anything else.

| To change | Edit |
| --- | --- |
| People and alumni | `_data/people.yml`, photos in `assets/people/` |
| Research themes | `_data/research.yml` |
| Selected papers (two to four per theme) | `_data/papers.yml` |
| News | `_data/news.yml` |
| Home page photo (optional) | `home_photo` in `_config.yml` |
| Joining the lab | `join.md` |
| Site color | `--accent` at the top of `assets/style.css` |

## Add yourself

Edit `_data/people.yml` on GitHub, add a square photo to `assets/people/`, and open a pull request. The instructions are at the top of the file.

## Preview locally

```bash
bundle install
bundle exec jekyll serve
```

## Deploy

The site is set up for Vercel (`vercel.json`): each pull request gets a preview link, and merging to `main` publishes. The previous site stays on AFS (`/afs/cs/group/koyejolab/www`) for about six months after the move, then CS IT removes it.

## Image metadata

The build fails if an image carries content credentials (C2PA) or other generator metadata. To check before you push: `ruby scripts/check-metadata.rb _site`.

## Logo

Files are in `assets/logo/` as SVG and PNG. Use the `-white` versions on dark backgrounds. The green is Palo Alto green, `#175E54`.

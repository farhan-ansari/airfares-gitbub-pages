# Air Fares LLC

A static, phone-inquiry travel website. Open `index.html` to preview it locally; all nine destination guides and the menu work without JavaScript. Region filters are a progressive enhancement.

## Updating the site

Edit package descriptions, sample trips, photo references and pricing benchmarks in `site-src/destinations.json`. The shared page templates are in `site-src/build.ps1`. From the repository root, regenerate the HTML with:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\site-src\build.ps1
```

Publish the generated `index.html`, `packages/` pages and `assets/` together. There are no runtime dependencies, tracking scripts, payment forms or live fare feeds. Refresh the estimates, sources and benchmark date before advertising prices. A destination benchmark is not an available quote for the illustrative departure airport.

## GitHub Pages and GoDaddy

1. Push the site to GitHub. Under **Settings > Pages**, choose **Deploy from a branch**, the branch containing the site, and **/(root)**.
2. Verify the default Pages URL first. All internal links and photos are relative so they also work under a project subpath.
3. When the exact hostname is confirmed, [verify ownership](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/verifying-your-custom-domain-for-github-pages) and enter it under **Settings > Pages > Custom domain**. No hostname has been assumed in this repo.
4. At GoDaddy, configure only the website DNS records according to [GitHub's custom-domain instructions](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site). For `www`, point the CNAME to `OWNER.github.io` (no repository path); for an apex domain, use GitHub's published Pages IP records. Preserve existing email records. Enable **Enforce HTTPS** after DNS verification and certificate issuance.

## Photography

Local JPEGs come from [Unsplash](https://unsplash.com/license) and [Pexels](https://www.pexels.com/license/). Each guide links to its image source. The Barcelona, Shanghai and Puerto Rico photographs are by AXP Photography, Pixabay and Taylen Lundequam, respectively.

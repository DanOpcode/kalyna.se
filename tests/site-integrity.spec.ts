import { test, expect } from 'playwright/test';

const AXE_SOURCE = require.resolve('axe-core/axe.min.js');

for (const [path, lang] of [['/', 'sv'], ['/en/', 'en']]) {
  test(lang + ': canonical formats, discovery and local resources remain consistent', async ({ page, request }) => {
    await page.goto(path);
    const canonical = 'https://www.kalyna.se' + path;
    await expect(page.locator('link[rel="canonical"]')).toHaveAttribute('href', canonical);
    const socialImagePath = `/images/social-portrait-${lang}.png`;
    const socialImageUrl = new URL(socialImagePath, canonical).href;
    await expect(page.locator('meta[property="og:image"]')).toHaveAttribute('content', socialImageUrl);
    await expect(page.locator('meta[name="twitter:image"]')).toHaveAttribute('content', socialImageUrl);
    const socialImage = await request.get(socialImagePath);
    expect(socialImage.ok()).toBe(true);
    expect(socialImage.headers()['content-type']).toContain('image/png');
    for (const [code, url] of [['sv', '/'], ['en', '/en/'], ['x-default', '/']]) {
      await expect(page.locator('link[hreflang="' + code + '"]')).toHaveAttribute('href', 'https://www.kalyna.se' + url);
    }
    await expect(page.locator('link[type="text/markdown"]')).toHaveAttribute('href', canonical + 'index.md');
    const markdown = await (await request.get(path + 'index.md')).text();
    for (const fact of ['Daniel Jonsson', 'Kalyna Solutions AB', 'daniel@kalyna.se', 'Carmenta', '2024–2026', '2022–2025', 'C#', 'DevOps']) {
      expect(markdown).toContain(fact);
      await expect(page.locator('main')).toContainText(fact);
    }
    const resources = await page.locator('[src], link[href], a[href], [srcset]').evaluateAll(elements =>
      [...new Set(elements.flatMap(el => [
        el.getAttribute('src'), el.getAttribute('href'),
        ...(el.getAttribute('srcset')?.split(',').map(item => item.trim().split(' ')[0]) ?? [])
      ]).filter((url): url is string => !!url))]);
    for (const resource of resources) {
      const url = new URL(resource, canonical);
      if (url.origin !== 'https://www.kalyna.se') continue;
      const response = await request.get(url.pathname);
      expect(response.ok(), url.href).toBe(true);
      if (url.hash && url.pathname === path) {
        expect(await page.locator('[id]').evaluateAll((els, id) => els.some(el => el.id === id), decodeURIComponent(url.hash.slice(1)))).toBe(true);
      }
    }
    const graph = JSON.parse(await page.locator('script[type="application/ld+json"]').innerText())['@graph'];
    const ids = graph.map(node => node['@id']);
    expect(new Set(ids).size).toBe(ids.length);
    for (const node of graph) {
      for (const value of Object.values(node)) {
        if (value && typeof value === 'object' && '@id' in value) expect(ids).toContain(value['@id']);
      }
      for (const key of ['image', 'logo']) if (node[key]) expect((await request.get(new URL(node[key]).pathname)).ok()).toBe(true);
    }
    expect(await page.locator('[onclick], [onchange]').count()).toBe(0);
    const sitemap = await (await request.get('/sitemap.xml')).text();
    expect([...sitemap.matchAll(/<loc>(.*?)<\/loc>/g)].map(match => match[1]).sort()).toEqual(['https://www.kalyna.se/', 'https://www.kalyna.se/en/']);
    const lastmod = await page.evaluate(({ sitemap, canonical }) => {
      const xml = new DOMParser().parseFromString(sitemap, 'application/xml');
      const entry = [...xml.querySelectorAll('url')].find(url => url.querySelector('loc')?.textContent === canonical);
      return entry?.querySelector('lastmod')?.textContent;
    }, { sitemap, canonical });
    expect(lastmod).toMatch(/^\d{4}-\d{2}-\d{2}$/);
    expect(new Date(lastmod!).toISOString().slice(0, 10)).toBe(lastmod);
    const robots = await (await request.get('/robots.txt')).text();
    expect(robots).toContain('Content-Signal: search=yes, ai-input=yes, ai-train=yes');
    const index = await (await request.get('/llms.txt')).text();
    for (const fact of [
      'Daniel Jonsson', 'Stockholm', 'Full-stack software development', 'DevOps',
      'Technical team leadership', '[Swedish (Svenska)](https://www.kalyna.se/index.md)',
      '[English](https://www.kalyna.se/en/index.md)', 'mailto:daniel@kalyna.se',
      'tel:+46707329868', 'https://linkedin.com/in/DanOpcode',
    ]) expect(index).toContain(fact);
  });

  test(lang + ': axe accessibility scan covers themes and disclosures', async ({ page }) => {
    await page.goto(path);
    await page.emulateMedia({ reducedMotion: 'reduce' });
    await page.addScriptTag({ path: AXE_SOURCE });
    const scan = async (label: string) => {
      const violations = await page.evaluate(async () => {
        const result = await (window as any).axe.run(document, {
          runOnly: { type: 'tag', values: ['wcag2a', 'wcag2aa', 'wcag21aa', 'wcag22aa'] }
        });
        return result.violations.map(v => ({ id: v.id, nodes: v.nodes.map(n => n.target) }));
      });
      expect(violations, label).toEqual([]);
    };
    const details = page.locator('details');
    const disclosureCount = await details.count();
    expect(disclosureCount).toBeGreaterThan(0);
    for (const theme of ['light', 'dark']) {
      await page.locator('#theme-preference').selectOption(theme);
      await expect(page.locator('html')).toHaveClass(theme === 'dark' ? /dark/ : /light/);
      await expect(page.locator('details[open]')).toHaveCount(0);
      await scan(theme + ' closed');
      for (let index = 0; index < disclosureCount; index++) {
        const disclosure = details.nth(index);
        await disclosure.locator('summary').click();
        await expect(disclosure).toHaveAttribute('open', '');
        await scan(theme + ' open disclosure ' + (index + 1));
        await disclosure.locator('summary').click();
        await expect(page.locator('details[open]')).toHaveCount(0);
      }
    }
  });
}

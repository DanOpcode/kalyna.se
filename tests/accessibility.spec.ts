import { test, expect } from 'playwright/test';

for (const lang of ['sv', 'en']) {
  test(lang + ': native disclosures without scripts, reflow, spacing and print', async ({ browser }) => {
    const context = await browser.newContext({ javaScriptEnabled: false, viewport: { width: 320, height: 800 } });
    const page = await context.newPage();
    await page.goto('http://127.0.0.1:4100' + (lang === 'en' ? '/en/' : '/'));
    await page.keyboard.press('Tab');
    await expect(page.locator('.skip-link')).toBeFocused();
    await page.keyboard.press('Enter');
    await expect(page.locator('main')).toBeFocused();
    for (const card of await page.locator('.company-item').all()) {
      await card.locator('summary').click();
      await expect(card.locator('.company-content')).toBeVisible();
    }
    await page.evaluate(() => { const style = document.createElement('style'); style.textContent = '* { line-height: 1.5 !important; letter-spacing: .12em !important; word-spacing: .16em !important; } p { margin-bottom: 2em !important; }'; document.head.append(style); });
    await expect(page.locator('body')).toHaveJSProperty('scrollWidth', 320);
    await page.evaluate(() => { document.documentElement.style.fontSize = '200%'; });
    await expect(page.locator('body')).toHaveJSProperty('scrollWidth', 320);
    await page.reload();
    await expect(page.locator('details[open]')).toHaveCount(0);
    await page.emulateMedia({ media: 'print', colorScheme: 'dark', contrast: 'more' });
    await expect(page.locator('.print-contact')).toBeVisible();
    await expect(page.locator('.print-contact a').first()).toHaveCSS('text-decoration-thickness', 'auto');
    await expect(page.locator('#company-1 time')).toBeVisible();
    const companyInfoRows = page.locator('.print-company dl > div');
    await expect(companyInfoRows).toHaveCount(6);
    for (const row of await companyInfoRows.all()) {
      await expect(row.locator('dt')).toBeVisible();
      await expect(row.locator('dd')).toBeVisible();
      await expect(row).toHaveCSS('justify-content', /^(flex|flow)-start$/);
    }
    await expect(page.locator('.settings-row')).toBeHidden();
    for (const summary of await page.locator('summary').all()) await expect(summary).toBeHidden();
    for (const panel of await page.locator('.company-content').all()) await expect(panel).toBeVisible();
    await context.close();
  });

  test(lang + ': landmarks, links, keyboard order and forced colors', async ({ page }) => {
    await page.goto(lang === 'en' ? '/en/' : '/');
    await expect(page.locator('h1')).toHaveCount(1);
    await expect(page.getByRole('main')).toHaveCount(1);
    const languageNavigation = page.getByRole('navigation', { name: 'Language / Språk' });
    await expect(languageNavigation.locator('a[hreflang="sv"]')).toHaveAccessibleName('Svenska');
    await expect(languageNavigation.locator('a[hreflang="en"]')).toHaveAccessibleName('English');
    const ids = await page.locator('[id]').evaluateAll(els => els.map(el => el.id));
    expect(new Set(ids).size).toBe(ids.length);
    for (const href of await page.locator('a[href^="#"]').evaluateAll(els => els.map(el => el.getAttribute('href')!.slice(1)))) expect(ids).toContain(href);
    await page.emulateMedia({ forcedColors: 'active', reducedMotion: 'reduce' });
    const focusables = page.locator('a:visible, button:visible, select:visible, summary:visible');
    for (const element of await focusables.all()) {
      await element.focus();
      await expect(element).toBeFocused();
      expect(await element.evaluate(el => getComputedStyle(el).outlineStyle)).not.toBe('none');
    }
    const summary = page.locator('summary').first();
    await summary.focus();
    await page.keyboard.press('Enter');
    await expect(page.locator('details').first()).toHaveAttribute('open', '');
    await expect(summary).toBeFocused();
    await page.keyboard.press('Space');
    await expect(page.locator('details').first()).not.toHaveAttribute('open', '');
  });
}

test('more contrast strengthens screen boundaries, links and keyboard focus', async ({ page }) => {
  await page.goto('/en/');
  const card = page.locator('.company-item').first();
  const summary = card.locator('summary');
  const link = page.locator('#daily-diff a').first();
  const skipLink = page.locator('.skip-link');
  await expect(summary).toHaveCSS('border-top-width', '0px');
  await expect(link).toHaveCSS('text-decoration-line', 'none');

  for (const colorScheme of ['light', 'dark'] as const) {
    await page.emulateMedia({ colorScheme, contrast: 'more' });
    await expect(page.locator('html')).toHaveCSS('color-scheme', colorScheme);
    for (const control of [card, summary, page.locator('#theme-preference')]) {
      await expect(control).toHaveCSS('border-top-width', '2px');
      await expect.poll(() => control.evaluate(el => {
        const { borderTopColor, color } = getComputedStyle(el);
        return borderTopColor === color;
      })).toBe(true);
    }
    await expect(link).toHaveCSS('text-decoration-line', 'underline');
    await expect(link).toHaveCSS('text-decoration-thickness', '2.24px');
  }

  await page.keyboard.press('Tab');
  await expect(skipLink).toBeFocused();
  await expect(skipLink).toHaveCSS('outline-width', '4px');

  await page.emulateMedia({ forcedColors: 'active' });
  await expect(summary).toHaveCSS('border-top-width', '1px');
  await expect(skipLink).toHaveCSS('outline-width', '3px');
});

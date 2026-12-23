import { expect, test } from '@playwright/test';

test('executions', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/');
    await expect(page.getByText('pairrun_40').first()).toBeVisible();
  });
});

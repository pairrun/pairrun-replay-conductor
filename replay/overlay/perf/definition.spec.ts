import { expect, test } from '@playwright/test';

test('definition', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/workflowDef/pairrun_20');
    await expect(page.getByText('pairrun_20').first()).toBeVisible();
  });
});

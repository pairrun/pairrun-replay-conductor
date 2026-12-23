import { expect, test } from '@playwright/test';

test('definitions', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/workflowDef');
    await expect(page.getByText(/pairrun_\d\d/).first()).toBeVisible();
  });
});

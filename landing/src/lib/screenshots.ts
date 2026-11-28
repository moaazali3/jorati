export interface ScreenshotItem {
  id: string;
  pathAr: string;
  pathEn: string;
  altAr: string;
  altEn: string;
  captionAr: string;
  captionEn: string;
}

/**
 * Ordered list of real app screenshots (1080x2340).
 * Place files in public/screenshots/ar/ and public/screenshots/en/
 * When this list is empty, PhoneMock renders the fallback illustrative mock.
 */
export const screenshots: ScreenshotItem[] = [];

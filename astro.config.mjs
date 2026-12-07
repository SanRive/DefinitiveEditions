import { defineConfig } from 'astro/config';

// On GitHub Pages the deploy workflow passes the real origin and base path
// (for example https://someone.github.io and /DefinitiveEditions).
// Locally the site runs at the root.
export default defineConfig({
  site: process.env.SITE_URL || 'http://localhost:4321',
  base: process.env.BASE_PATH || '/',
  trailingSlash: 'ignore',
  markdown: {
    // Code blocks are styled by each edition's own theme.
    syntaxHighlight: false,
  },
});

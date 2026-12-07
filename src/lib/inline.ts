// Data files use a small subset of inline Markdown so the same string works on the
// web page (as HTML) and in the plain-text agent runbook (as Markdown):
//   `code`   **bold**   [label](https://… or #anchor)   {{kbd:F10}}
export function inline(source: string): string {
  const escaped = source
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;');
  return escaped
    .replace(/`([^`]+)`/g, '<code>$1</code>')
    .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>')
    .replace(/\[([^\]]+)\]\(((?:https?:|#)[^)\s]+)\)/g, '<a href="$2">$1</a>')
    .replace(/\{\{kbd:([^}]+)\}\}/g, '<kbd>$1</kbd>');
}

// The same string for a Markdown document: only the kbd marker needs converting.
export function plain(source: string): string {
  return source.replace(/\{\{kbd:([^}]+)\}\}/g, '$1');
}

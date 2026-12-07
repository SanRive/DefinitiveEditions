import type { Edition } from '../data/types';
import { plain } from './inline';
import { absolute, kindLabel, readScript, type Stage } from './site';
import { reportTemplate, workflow } from './agent';

// The machine-readable description of an edition: served at /<slug>/manifest.json.
export function buildManifest(edition: Edition, stages: Stage[], site: URL | undefined) {
  return {
    guide: `Definitive Editions: ${edition.title}`,
    overview_page: absolute(`${edition.slug}/`, site),
    human_guide: absolute(`${edition.slug}/guide/`, site),
    agent_page: absolute(`${edition.slug}/agents/`, site),
    runbook: absolute(`${edition.slug}/agent.md`, site),
    game: edition.game,
    tested: edition.tested,
    platform: 'Windows 10/11, Windows PowerShell 5.1',
    paths: edition.paths,
    workflow: workflow.map((w) => ({ step: w.title, detail: plain(w.body) })),
    rules: edition.agent.rules.map(plain),
    decisions: edition.agent.decisions ?? [],
    stages: stages.map((s) => ({
      id: s.data.order,
      title: s.data.title,
      kind: s.data.kind,
      kind_meaning: kindLabel[s.data.kind],
      interactive: s.data.interactive,
      needs_login: s.data.needsLogin ?? null,
      authors: s.data.authors ?? null,
      version_tested: s.data.tested ?? null,
      sources: s.data.sources,
      backup_first: s.data.backup,
      writes: s.data.changes,
      check: s.data.check ? plain(s.data.check) : null,
      anchor: absolute(`${edition.slug}/agents/#stage-${s.data.order}`, site),
    })),
    downloads: edition.downloads.map((d) => ({
      file: d.file,
      url: d.url,
      source: d.source,
      size_mb: d.sizeMb ?? null,
      sha256: d.sha256 ?? null,
      accepted_sha256: d.acceptedSha256 ?? null,
      supplied_by: d.suppliedBy ?? 'download',
      optional: d.optional ?? false,
      note: d.note ? plain(d.note) : null,
    })),
    scripts: edition.agent.scripts.map((s) => ({
      file: s.file,
      title: s.title,
      purpose: s.purpose,
      url: absolute(`${edition.slug}/scripts/${s.file}`, site),
    })),
    checks: edition.agent.checks.map((c) => ({
      file: c.file,
      must_contain: c.mustContain,
      must_not_contain: c.mustNotContain ?? [],
      meaning: c.meaning,
    })),
    ignore: edition.agent.ignore.map(plain),
    end_state: (edition.agent.inventory ?? []).map((i) => ({ path: i.path, what: plain(i.what), version: i.version ?? null, sha256_prefix: i.sha256Prefix ?? null })),
    not_tested: edition.agent.notTested.map(plain),
    controls: edition.controls.map((c) => ({ key: plain(c.key), action: plain(c.action) })),
    measured: edition.performance,
    measured_note: edition.performanceNote,
    credits: edition.credits,
  };
}

// The plain-Markdown runbook for agents: served at /<slug>/agent.md.
export function buildRunbook(edition: Edition, stages: Stage[], site: URL | undefined): string {
  const out: string[] = [];
  const p = (s = '') => out.push(s);

  p(`# ${edition.title}: agent runbook`);
  p();
  p(`> Definitive Editions. Agent page (same content, as HTML): ${absolute(`${edition.slug}/agents/`, site)}`);
  p(`> Short guide for people: ${absolute(`${edition.slug}/guide/`, site)}`);
  p(`> Manifest (JSON): ${absolute(`${edition.slug}/manifest.json`, site)}`);
  p(`> Tested ${edition.tested.date} on ${edition.tested.system}. Game: ${edition.tested.gameVersion}. Driver: ${edition.tested.driver}.`);
  p();
  p(plain(edition.lede));
  p();
  p('You are helping a person install this on their own Windows PC. Follow the rules, then the stages in order.');
  p();
  p('## How to work');
  p();
  workflow.forEach((w, i) => p(`${i + 1}. **${w.title}.** ${plain(w.body)}`));
  p();
  p('## Rules');
  p();
  edition.agent.rules.forEach((r, i) => p(`${i + 1}. ${plain(r)}`));
  p();
  p('## Paths');
  p();
  Object.entries(edition.paths).forEach(([k, v]) => p(`- \`${k}\` = \`${v}\``));
  p();
  p('## How the pieces fit');
  p();
  p(plain(edition.chainIntro));
  p();
  edition.chain.forEach((c) => p(`- \`${c.file}\`: ${plain(c.what)}`));
  p();
  p('## Before you start');
  p();
  edition.groundRules.forEach((r) => p(`- ${plain(r)}`));
  p();
  if (edition.agent.decisions?.length) {
    p('## Questions to ask');
    p();
    p('Ask each at the stage where it matters. The tested answer is a default to offer, not to assume.');
    p();
    edition.agent.decisions.forEach((d) => p(`- Stage ${d.stage}: ${plain(d.question)} Tested: ${plain(d.tested)}`));
    p();
  }
  p('## Downloads');
  p();
  for (const d of edition.downloads) {
    p(`- **${d.file}**${d.optional ? ' (optional)' : ''}`);
    p(`  - Source: ${d.url ? d.url : 'none'} (${d.source})`);
    if (d.sizeMb) p(`  - Size: about ${d.sizeMb} MB`);
    if (d.sha256) p(`  - SHA-256: \`${d.sha256}\``);
    if (d.acceptedSha256) Object.entries(d.acceptedSha256).forEach(([k, v]) => p(`  - Accepted SHA-256 (${k}): \`${v}\``));
    if (d.suppliedBy === 'person') p('  - Supplied by the person. Never download it yourself.');
    if (d.note) p(`  - ${plain(d.note)}`);
  }
  p();
  p('## Stages');
  for (const s of stages) {
    p();
    p(`### Stage ${s.data.order}. ${s.data.title}`);
    p();
    p(`- Kind: ${kindLabel[s.data.kind]}`);
    p(`- Done by: ${s.data.interactive ? 'the person (interactive)' : 'the agent can do this'}`);
    if (s.data.authors) p(`- By: ${s.data.authors}`);
    if (s.data.tested) p(`- Tested version: ${s.data.tested}`);
    if (s.data.needsLogin) p(`- Needs the person's login: ${s.data.needsLogin}`);
    if (s.data.backup.length) p(`- Back up first: ${s.data.backup.map((b) => '`' + b + '`').join(', ')}`);
    if (s.data.changes.length) p(`- Writes: ${s.data.changes.map((c) => '`' + c + '`').join(', ')}`);
    s.data.sources.forEach((src) => p(`- Source: [${src.label}](${src.url})`));
    p();
    p((s.body ?? '').trim());
    if (s.data.check) {
      p();
      p(`**Check:** ${plain(s.data.check)}`);
    }
  }
  p();
  if (edition.agent.inventory?.length) {
    p('## End state');
    p();
    p("What the folder holds once every stage is done. A hash prefix is the first 16 characters of the tested file's SHA-256.");
    p();
    const tick = '`';
    edition.agent.inventory.forEach((i) =>
      p(
        `- ${tick}${i.path}${tick}: ${plain(i.what)}${/[.)]$/.test(i.what) ? '' : '.'}` +
          (i.version ? ` Version ${i.version}.` : '') +
          (i.sha256Prefix ? ` SHA-256 starts ${tick}${i.sha256Prefix}${tick}.` : ''),
      ),
    );
    p();
  }
  p('## Scripts');
  p();
  p('Read each script before running it. Run them block by block. They are also served as files.');
  for (const sc of edition.agent.scripts) {
    p();
    p(`### ${sc.title}`);
    p();
    p(`${sc.purpose} File: ${absolute(`${edition.slug}/scripts/${sc.file}`, site)}`);
    p();
    p('```powershell');
    p(readScript(edition.slug, sc.file));
    p('```');
  }
  p();
  p('## Log checks');
  p();
  for (const c of edition.agent.checks) {
    p(`- \`${c.file}\` must contain ${c.mustContain.map((m) => `\`${m}\``).join(' and ')}${c.mustNotContain?.length ? `, and must not contain ${c.mustNotContain.map((m) => `\`${m}\``).join(' or ')}` : ''}. Meaning: ${c.meaning}.`);
  }
  p();
  p('Messages to ignore:');
  edition.agent.ignore.forEach((i) => p(`- ${plain(i)}`));
  p();
  p('## Controls');
  p();
  edition.controls.forEach((c) => p(`- ${plain(c.key)}: ${plain(c.action)}`));
  p();
  p('## Tuning');
  p();
  edition.tuning.forEach((t) => p(`- **${t.control}**: ${plain(t.effect)} ${plain(t.advice)}`));
  if (edition.tuningNote) {
    p();
    p(plain(edition.tuningNote));
  }
  p();
  p('## Measured performance');
  p();
  edition.performance.forEach((r) => p(`- ${r.setup}: DLSS 5 cost ${r.cost}; ${r.fps}`));
  p();
  p(edition.performanceNote);
  p();
  p('## Troubleshooting');
  p();
  edition.troubleshooting.forEach((t) => p(`- ${plain(t.symptom)}. Cause: ${plain(t.cause)}. Fix: ${plain(t.fix)}.`));
  p();
  p('## Removal');
  p();
  edition.removal.forEach((r) => p(`- ${plain(r)}`));
  p();
  p('## Not tested');
  p();
  edition.agent.notTested.forEach((n) => p(`- ${plain(n)}`));
  p();
  p('## Report');
  p();
  p('Report back in this shape:');
  p();
  p('```');
  p(reportTemplate(edition, stages.map((s) => ({ order: s.data.order, title: s.data.title }))));
  p('```');
  p();
  p('## Credits');
  p();
  edition.credits.forEach((c) => p(`- ${c.work}: ${c.author} ${c.links.map((l) => `[${l.label}](${l.url})`).join(', ')}`));
  p();
  edition.disclaimer.forEach((d) => {
    p(d);
    p();
  });
  return out.join('\n');
}

import type { Edition } from '../data/types';

// How an agent works through any edition. Inline Markdown (see inline.ts).
export const workflow: { title: string; body: string }[] = [
  {
    title: 'Read everything first',
    body: 'Read this whole page, or `agent.md`, before touching anything. Then tell the person, in a few lines, what will change on their PC, roughly how long it takes, which steps need them, and the ground rules.',
  },
  {
    title: 'Confirm the facts',
    body: 'Ask where the game is installed and which GPU they have. Never assume a default path. Run the preflight checks, which change nothing.',
  },
  {
    title: 'One stage at a time',
    body: 'For each stage: say what it does, ask its questions, make sure the game is closed, back up what it lists, ask before each download and verify its hash, do your part or prepare the person\'s part, then run the stage\'s check. Move on only when the check passes.',
  },
  {
    title: 'Leave the person\'s steps to them',
    body: 'Logins, interactive installers, in-game menus and every security decision belong to the person. Give the exact choice to make, wait, then verify the result from files and logs.',
  },
  {
    title: 'Stop on surprises',
    body: 'A hash mismatch, an antivirus detection, an unexpected file already in place, or a check that fails twice: stop, report exactly what you saw, and ask. Don\'t work around it.',
  },
  {
    title: 'Verify after launch',
    body: 'Have the person start the game, then read the logs with the verification script. Logs stay open while the game runs, so read them with sharing enabled.',
  },
  {
    title: 'Report truthfully',
    body: 'End with the report at the bottom of this page: each stage as passed, failed or not checked, what you backed up and where, and what you could not verify.',
  },
];

export function reportTemplate(edition: Edition, stages: { order: number; title: string }[]): string {
  const lines = [
    `${edition.title}: install report`,
    '',
    'Game folder:   <confirmed path>',
    'GPU / driver:  <from preflight>',
    'Backup:        <backup folder>',
    '',
    ...stages.map((s) => `Stage ${String(s.order).padStart(2)}  ${s.title.padEnd(36)}  PASS | FAIL | NOT CHECKED  <evidence: log line, file date or the person's confirmation>`),
    '',
    'Downloads verified:   <file: hash matched | newer release, person approved>',
    'Differences from the tested setup:  <versions, choices, anything skipped>',
    'Not checked:          <what you could not verify, and why>',
    'Measured:             <DLSS 5 cost and frame rate from the logs, if available>',
  ];
  return lines.join('\n');
}

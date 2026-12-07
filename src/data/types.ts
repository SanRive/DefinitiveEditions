export type EditionSlug = 'ff13' | 'elden-ring';

export interface Link {
  label: string;
  url: string;
}

export interface Download {
  file: string;
  // where to get it; null when no public download page exists
  url: string | null;
  source: string;
  sizeMb?: number;
  sha256?: string;
  // several acceptable hashes, keyed by variant
  acceptedSha256?: Record<string, string>;
  suppliedBy?: 'person';
  optional?: boolean;
  note?: string;
}

export interface LogCheck {
  file: string;
  mustContain: string[];
  mustNotContain?: string[];
  meaning: string;
}

export interface AgentScript {
  file: string; // served at /<slug>/scripts/<file>
  title: string;
  purpose: string;
}

// A vanilla-versus-edition screenshot pair. Images live in public/<slug>/compare/.
// Leave vanilla/edition out until the screenshots exist: the page shows a placeholder.
export interface Comparison {
  title: string;
  caption: string;
  vanilla?: string;
  edition?: string;
}

// Something the agent must ask the person, with what the tested setup chose.
export interface Decision {
  stage: number;
  question: string;
  tested: string;
}

// A file that should exist once the whole guide is done.
export interface InventoryItem {
  path: string;
  what: string;
  version?: string;
  // first 16 hex characters of the tested file's SHA-256
  sha256Prefix?: string;
}

export interface Edition {
  slug: EditionSlug;
  game: string;
  title: string;
  kicker: string;
  summary: string;
  lede: string;
  tested: {
    date: string;
    system: string;
    gameVersion: string;
    driver: string;
  };
  facts: { label: string; value: string }[];
  // short lines for the overview page: what you get
  highlights: { title: string; body: string }[];
  comparisons: Comparison[];
  paths: Record<string, string>;
  chainIntro: string;
  chain: { file: string; what: string; helper?: boolean }[];
  chainNotes: string[];
  requirements: { need: string; detail: string }[];
  groundRules: string[];
  downloads: Download[];
  controls: { key: string; action: string }[];
  tuning: { control: string; effect: string; advice: string }[];
  tuningNote?: string;
  performance: { setup: string; cost: string; fps: string }[];
  performanceNote: string;
  extras: { title: string; body: string }[];
  troubleshooting: { symptom: string; cause: string; fix: string }[];
  removal: string[];
  agent: {
    rules: string[];
    scripts: AgentScript[];
    checks: LogCheck[];
    ignore: string[];
    notTested: string[];
    decisions?: Decision[];
    inventory?: InventoryItem[];
  };
  credits: { work: string; author: string; links: Link[] }[];
  disclaimer: string[];
}

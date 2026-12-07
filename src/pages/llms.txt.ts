import type { APIRoute } from 'astro';
import { editions } from '../data';
import { absolute } from '../lib/site';

// https://llmstxt.org: a plain index that tells an AI agent where the machine-readable material is.
export const GET: APIRoute = ({ site }) => {
  const lines: string[] = [
    '# Definitive Editions',
    '',
    '> Tested, step-by-step guides for rebuilding PC games into their definitive editions: engine fixes, HD assets and NVIDIA DLSS 5 neural rendering. Each guide has a page for people, a Markdown runbook for AI agents and a JSON manifest.',
    '',
    'If you are an AI agent helping someone install one of these, read the runbook for that game first. It contains the rules, every stage, the PowerShell scripts and the log checks. The rules are not optional: ask before downloading, verify hashes, never fetch the DLSS 5 model file yourself, and never change Windows security settings.',
    '',
  ];
  for (const e of editions) {
    lines.push(`## ${e.title}`);
    lines.push('');
    lines.push(`- [Agent runbook](${absolute(`${e.slug}/agent.md`, site)}): ${e.summary}`);
    lines.push(`- [Manifest (JSON)](${absolute(`${e.slug}/manifest.json`, site)}): stages, downloads with SHA-256, scripts, log checks`);
    lines.push(`- [Agent setup page (HTML version of the runbook)](${absolute(`${e.slug}/agents/`, site)})`);
    lines.push(`- [Short guide for people](${absolute(`${e.slug}/guide/`, site)})`);
    for (const s of e.agent.scripts) {
      lines.push(`- [${s.file}](${absolute(`${e.slug}/scripts/${s.file}`, site)}): ${s.purpose}`);
    }
    lines.push('');
  }
  return new Response(lines.join('\n'), { headers: { 'Content-Type': 'text/plain; charset=utf-8' } });
};

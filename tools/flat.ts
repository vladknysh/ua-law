// Decoding numbers whose superscript was flattened in the Rada's plain text: "2971" may be 297¹.
export type No = { n: number; s: number };

/** Every way to read the digits of a flattened number: "2971" is 2971, 297-1, 29-71 or 2-971. */
export function readings(raw: string): No[] {
  const out: No[] = [{ n: Number(raw), s: 0 }];
  for (let k = 1; k < raw.length; k++) {
    const suf = raw.slice(k);
    if (suf.startsWith("0") || suf.length > 2) continue;
    out.push({ n: Number(raw.slice(0, k)), s: Number(suf) });
  }
  return out;
}

const key = (x: No) => x.n * 1000 + x.s;

/**
 * Pick one reading per heading so the sequence strictly increases, minimising the total gap between
 * consecutive base numbers, with a small cost per suffix so plain readings win ties.
 */
export function decodeSeq(raws: string[]): No[] {
  type Cell = { no: No; cost: number; prev: number };
  const layers: Cell[][] = [];
  raws.forEach((raw, i) => {
    const cands = readings(raw);
    layers.push(cands.map((no) => {
      if (i === 0) return { no, cost: (no.n - 1) + (no.s ? 0.5 : 0), prev: -1 };
      let best = { cost: Infinity, prev: -1 };
      layers[i - 1]!.forEach((p, j) => {
        // Out of order (a duplicate number in the source) is allowed at a large cost, so decoding never fails.
        const c = p.cost + Math.abs(no.n - p.no.n) + (no.s ? 0.5 : 0) + (key(no) <= key(p.no) ? 1e6 : 0);
        if (c < best.cost) best = { cost: c, prev: j };
      });
      return { no, ...best };
    }));
  });
  const last = layers.at(-1) ?? [];
  let j = last.reduce((b, c, k) => (c.cost < last[b]!.cost ? k : b), 0);
  const out: No[] = [];
  for (let i = layers.length - 1; i >= 0; i--) {
    const cell = layers[i]![j]!;
    out.unshift(cell.no);
    j = cell.prev;
  }
  return out;
}


// Downloads (or reads from cache) every act in ACTS and prints its first line, to confirm the register number.
import { ACTS } from "./acts.ts";
import { fetchAct } from "./rada.ts";

for (const a of ACTS) {
  const text = await fetchAct(a.rada);
  console.log(a.id.padEnd(14), a.rada.padEnd(12), String(text.length).padStart(8), text.split("\n")[0]!.trim().slice(0, 70));
}

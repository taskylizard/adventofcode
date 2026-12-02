import { run } from "@aockit/core";

run({
  part1: (ctx) => {
    let n = 0;
    for (const c of ctx.raw.trim()) n += ("roygbv".indexOf(c) - (n % 6) + 6) % 6 || 6;
    return n;
  },
  part2: (ctx) => {
    let n = 0;
    for (const c of [...ctx.raw.trim()].sort((a, b) => "rvbgyo".indexOf(a) - "rvbgyo".indexOf(b)))
      n += ("roygbv".indexOf(c) - (n % 6) + 6) % 6 || 6;

    return n;
  },
});

import run, { type Solution } from "@aockit/core";

function count(part: 1 | 2, eq: bigint[], val: bigint, idx = 2): bigint {
  if (idx === eq.length) {
    return eq[0] === val ? 1n : 0n;
  } else if (val > eq[0]) {
    return 0n;
  }
  // recusively count the number of occurences of the value in the array
  return (
    count(part, eq, val + eq[idx], idx + 1) +
    count(part, eq, val * eq[idx], idx + 1) +
    (part === 1 ? 0n : count(part, eq, BigInt(`${val}${eq[idx]}`), idx + 1))
  );
}

const part1: Solution = (input) => {
  const lines = input.read("lines");

  const nums = lines.map((eq) => eq.match(/\d+/g)!.map(BigInt));

  return nums
    .filter((eq) => count(1, eq, eq[1]))
    .map(([v]) => v)
    .reduce((a, b) => a + b, 0n);
};

const part2: Solution = (input) => {
  const lines = input.read("lines");

  const nums = lines.map((eq) => eq.match(/\d+/g)!.map(BigInt));

  return nums
    .filter((eq) => count(2, eq, eq[1]))
    .map(([v]) => v)
    .reduce((a, b) => a + b, 0n);
};

run({
  part1,
  part2,
  bench: {
    tool: "tinybench",
    async bench({ Bench }, input) {
      const bench = new Bench({ time: 1000 });
      bench.add("Part 1", () => part1(input));
      bench.add("Part 2", () => part2(input));
      await bench.run();
      console.table(bench.table());
    },
  },
});

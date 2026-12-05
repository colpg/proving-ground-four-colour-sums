#!/usr/bin/env python3
"""witness.py: colourings for this goal, checked by plain code and written as Lean answers.

  python3 tools/witness.py check N COLOURING      does the colouring avoid N? (exit 0: yes; 1: no, with the reason)
  python3 tools/witness.py lean N COLOURING       the same check, then the Lean answer for the problem avoid_N on stdout
  python3 tools/witness.py data                   checks every colouring of data/four_colour_witnesses.json

A colouring of 1 .. N-1 is a string of N-1 digits out of 0, 1, 2, 3: its k-th digit, counting from 1, is the colour
of k. It avoids N when no set of distinct numbers of one colour sums to N.

The check here shares nothing with Lean: for each colour it keeps the set of sums that distinct numbers of that
colour can make, as the bits of one integer, and looks at bit N. It is a convenience. What counts is the judge: the
Lean answer applies `TargetSums.certifyBits` from the goal's library, and Lean's kernel computes the same sets."""
import json, os, sys

COLOURS = 4


def why_not(n, s):
    """None when the colouring avoids n; otherwise a sentence that says what is wrong."""
    if len(s) != n - 1: return "a colouring of 1 .. %d has %d digits, and this has %d" % (n - 1, n - 1, len(s))
    if not set(s) <= set("0123"): return "the digits are 0, 1, 2 and 3 only"
    for c in "0123":
        reach = {0: []}                                     # sum -> the numbers that make it
        for i, ch in enumerate(s, 1):
            if ch != c: continue
            for t, used in list(reach.items()):
                if t + i <= n and t + i not in reach: reach[t + i] = used + [i]
        if n in reach: return "colour %s holds %s, which sum to %d" % (c, " + ".join(map(str, reach[n])), n)
    return None


def lean(n, s):
    masks = [sum(1 << i for i, ch in enumerate(s, 1) if ch == c) for c in "012"]
    return ("import TargetSums.Statements\n\n"
            "namespace Avoid%d\n" % n +
            "/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/\n"
            "def colour (x : Nat) : Fin %d :=\n" % COLOURS +
            "".join("  if Nat.testBit 0x%x x then %d else\n" % (m, k) for k, m in enumerate(masks)) +
            "  3\n"
            "end Avoid%d\n\n" % n +
            "theorem TargetSums.avoid_%d : TargetSums.avoid_%d.Statement :=\n" % (n, n) +
            "  TargetSums.certifyBits Avoid%d.colour (by decide +kernel)\n" % n)


def main(argv):
    if len(argv) == 3 and argv[0] in ("check", "lean") and argv[1].isdigit():
        n, s = int(argv[1]), argv[2]; bad = why_not(n, s)
        if bad: print("NOT a colouring that avoids %d: %s" % (n, bad), file=sys.stderr); return 1
        if argv[0] == "check": print("avoids %d: no set of distinct numbers of one colour sums to it" % n)
        else: sys.stdout.write(lean(n, s))
        return 0
    if argv == ["data"]:
        path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data", "four_colour_witnesses.json")
        j = json.load(open(path, encoding="utf-8")); d = dict(j["colourings"])
        for n, o in j.get("found_by_others", {}).get("colourings", {}).items():
            assert n not in d, "target %s is listed twice" % n
            d[n] = o["colouring"]
        wrong = [(n, why_not(int(n), s)) for n, s in d.items() if why_not(int(n), s)]
        for n, w in wrong: print("target %s: %s" % (n, w), file=sys.stderr)
        print("%d colourings, %d of them wrong" % (len(d), len(wrong))); return 1 if wrong else 0
    print(__doc__, file=sys.stderr); return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

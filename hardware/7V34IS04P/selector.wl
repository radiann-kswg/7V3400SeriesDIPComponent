(* IS04 Rev.0. Static switch paths, plus both orders of each two-bit edge.
   Evaluate from the DIP repository root. No assumption about analog timing. *)
Module[{rows, expected, code, taps, level, states, checks, paths, swap},
 rows = Rest[Import["docs/datasheets/truth-table.csv", "CSV"]];
 expected = Cases[rows, {"7V34IS04P", a_, _, y_, ___} :> {a, y}];
 states = {"L", "M", "H"};
 If[Sort[First /@ expected] =!= Sort[states], Return[$Failed]];
 (* The lower and upper thresholds separate adjacent nominal levels.
    Only their ordering is needed for this static selector test. *)
 code[a_] := Boole /@ {a != "L", a == "H"};
 (* B selects L or the A switch output. Tap order is L,M,H. *)
 taps[{a_, b_}] := {b, (1 - b) a, (1 - b) (1 - a)};
 level[bits_] := Pick[states, taps[bits], 1];
 checks = {#[[1]], code[#[[1]]], #[[2]], level[code[#[[1]]]]} & /@ expected;
 swap = Select[checks, level[Reverse[#[[2]]]] != {#[[3]]} &];
 paths = Table[With[{x = code[edge[[1]]], y = code[edge[[2]]]},
    {edge, If[HammingDistance[x, y] == 2,
      {#, level[#]} & /@ {{y[[1]], x[[2]]}, {x[[1]], y[[2]]}}, {}]}],
    {edge, Permutations[states, {2}]}];
 {$Version, checks, 6 Length[checks],
  Count[checks, {_, _, y_, z_} /; z != {y}], {"01", level[{0, 1}]},
  {"A/B swapped", swap[[All, 1]]}, paths}
]

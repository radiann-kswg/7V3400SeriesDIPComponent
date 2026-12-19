(* 7V34 Rev.0 specification model. Evaluate from the repository root. *)
Module[{rows, test, states, checks, wrong},
 rows = Rest[Import["docs/datasheets/logic-check.csv", "CSV"]];
 states = {"L", "M", "H"};
 test[row_] := Module[{op, x, p, n, lo, hi, taps, y, count},
   op = StringTake[row[[1]], {7, 8}];
   x = If[op == "04", {row[[2]]}, row[[2 ;; 3]]];
   (* AL: PMOS and NMOS conduction paths. *)
   p = If[op == "02", And, Or] @@ (# != "H" & /@ x);
   n = If[op == "02", Or, And] @@ (# != "L" & /@ x);
   (* IS: lower and upper threshold results combined before inversion. *)
   lo = If[op == "02", Or, And] @@ (# != "L" & /@ x);
   hi = If[op == "02", Or, And] @@ (# == "H" & /@ x);
   taps = Boole /@ {lo && hi, lo && !hi, !lo && !hi};
   y = If[StringTake[row[[1]], {5, 6}] == "AL",
     states[[2 + Boole[p] - Boole[n]]], states[[First[Ordering[taps, -1]]]]];
   count = If[op == "04", 6, 4];
   {count, y == row[[4]], Total[taps] == 1, p || n}
 ];
 checks = test /@ rows;
 wrong = Select[Tuples[states, 2], Function[pair,
   With[{out = Function[op, First[Select[rows,
      #[[1]] == "7V34AL" <> op <> "P" && #[[2 ;; 3]] == pair &]][[4]]]},
     out["00"] != out["02"]]]];
 { $Version, Length[checks], Total[checks[[All, 1]]],
   Count[checks[[All, 2 ;; 4]], False, Infinity], Length[wrong], First[wrong] }
]

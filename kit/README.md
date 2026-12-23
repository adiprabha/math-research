# FHM research kit | 21 December 2026

Start a new Claude session with the contents of **Claude-FHM-Prompt.md**. Give only the director access to the other material until the first independent research memos have been written. The mathematics in Structural-Route.md is a proposed reduction for audit. It is not a complete proof.

## Reproduction

Run from the unpacked directory using Python 3.10 or later. Only the standard library is needed.

    python3 check_two_parts.py --bound 4
    python3 cross_check.py
    python3 flip_check.py

The first command repeats the full pilot. Use --bound 2 for a quick check. The maximum step 4 gives the results in pilot-output.txt. The program tests the two-part coefficient identity only. It includes deleted vertices and isomorphic duplicates. There are 78,124 nonzero multiplicity vectors, of which 4^7 have full support. Increasing the bound is a poor substitute for finding useful structure.

The second program compares the recurrence with exact spanning-subgraph inclusion–exclusion on small instances. It should report 5,117 matching coefficients. It uses random seed 217123 and a fixed graph and edge cutoff. The code independently recomputes the coefficient from spanning subgraphs. It does not validate every large pilot entry by two methods.

The third program enumerates the 72 acyclic orientations of the six-vertex obstruction in the notes. It should give four classes with counts (6,4), (6,4), (6,12), (6,12), hence coefficient 8. The second count marks each vertex whose reachable set has size two and whose complement has a unique source. Because all edges into that set from its complement point inward, the two restrictions are exactly the ordered pair of unique-source orientations.

## Limits

The sources for the problem and for the structural route are linked in the prompt and notes. A late or private solution may be missing. Repeat the status search before committing substantial resources. Do not describe the computational tests as a general theorem or the proposed structural reduction as published work.

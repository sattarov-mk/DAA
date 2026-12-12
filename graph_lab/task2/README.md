readme сделано с ии однако я сам всё решал и что писать в ридми тоже сам писал 
иишка только сделала всё в соответствующее состояние


## 1. Problem Link & Summary
* **Link:** [994. Rotting Oranges](https://leetcode.com/problems/rotting-oranges/)
* **Summary:** Given an $m \times n$ grid (`0` = empty, `1` = fresh orange, `2` = rotten orange), every minute any fresh orange 4-directionally adjacent to a rotten one becomes rotten. Return the minimum minutes until no fresh oranges remain, or `-1` if some cannot be reached.

## 2. Graph Model
* **Vertices ($V$):** Cells containing fresh (`1`) or rotten (`2`) oranges. Empty cells (`0`) are obstacles, not vertices.
* **Edges ($E$):** Undirected, unweighted edges (cost = 1 minute) between horizontally or vertically adjacent orange cells.
* **Implicit Graph:** The `grid` itself acts as the graph; neighbors are checked on the fly via offsets `(-1,0), (1,0), (0,-1), (0,1)`.

## 3. Chosen Algorithm & Justification
* **Algorithm:** **Multi-Source BFS** processed level-by-level.
* **Why it fits:** Infection spreads simultaneously from all initially rotten oranges. Enqueuing all `2`s at minute `0` forms the initial frontier, and BFS guarantees the shortest path (minimum minutes) to every reachable fresh orange in an unweighted graph.

## 4. Step-by-Step Worked Trace

```text
Minute 0 (Start)      Minute 1              Minute 2              Minute 3              Minute 4
[ 2,  1,  1 ]         [ 2,  2,  1 ]         [ 2,  2,  2 ]         [ 2,  2,  2 ]         [ 2,  2,  2 ]
[ 1,  1,  0 ]   -->   [ 2,  1,  0 ]   -->   [ 2,  2,  0 ]   -->   [ 2,  2,  0 ]   -->   [ 2,  2,  0 ]
[ 0,  1,  1 ]         [ 0,  1,  1 ]         [ 0,  1,  1 ]         [ 0,  2,  1 ]         [ 0,  2,  2 ]
```

* **Minute 0:** `fresh = 6`, `Queue = [(0,0)]`
* **Minute 1:** Pop `(0,0)` $\rightarrow$ infect `(0,1), (1,0)`. `fresh = 4`, `Queue = [(0,1), (1,0)]`
* **Minute 2:** Pop `(0,1), (1,0)` $\rightarrow$ infect `(0,2), (1,1)`. `fresh = 2`, `Queue = [(0,2), (1,1)]`
* **Minute 3:** Pop `(0,2), (1,1)` $\rightarrow$ infect `(2,1)`. `fresh = 1`, `Queue = [(2,1)]`
* **Minute 4:** Pop `(2,1)` $\rightarrow$ infect `(2,2)`. `fresh = 0`, `Queue = [(2,2)]`
* **Done:** Loop ends (`fresh == 0`), returns `4`.

## 5. Correctness
* **All sources enqueued first:** Enqueuing every initial `2` before BFS starts simulates parallel infection across all sources at once.
* **Visited & Termination:** Overwriting `1` with `2` prevents re-visiting cells. Tracking `freshCount` stops the timer the exact minute the last reachable orange rots and detects isolated oranges (`freshCount > 0` $\rightarrow$ `-1`).

## 6. Complexity
* **Time:** $O(m \cdot n)$ — initial grid scan plus each cell is enqueued and processed at most once with 4 $O(1)$ neighbor checks.
* **Auxiliary Space:** $O(m \cdot n)$ — in the worst case (all cells initially `2`), the queue holds $m \cdot n$ coordinates.

## 7. Edge Cases & Tests
* **No fresh oranges:** `[[0, 2]]` $\rightarrow$ `0`
* **Unreachable fresh orange:** `[[2, 1, 1], [0, 1, 1], [1, 0, 1]]` $\rightarrow$ `-1`
* **Multiple initial sources:** `[[2, 1, 1], [1, 1, 1], [1, 1, 2]]` $\rightarrow$ `2`

## 8. Evidence & Video
* **Code:** [`Solution.dart`](./Solution.dart)
* **LeetCode Accepted:** ![Accepted](./accepted.png)
* **Video Walkthrough:** [Watch Video](https://your-video-link-here)

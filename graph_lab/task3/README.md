тут так же

## 1. Problem Link & Summary
* **Link:** [207. Course Schedule](https://leetcode.com/problems/course-schedule/)
* **Summary:** Given `numCourses` ($0$ to $V-1$) and `prerequisites` pairs `[a, b]` (must take `b` before `a`), determine if all courses can be finished.

## 2. Graph Model
* **Vertices ($V$):** Courses $0, 1, \dots, V - 1$.
* **Directed Edges ($E$):** Each pair `[a, b]` creates a directed edge **$b \rightarrow a$** (prerequisite $b$ unlocks course $a$).
* **Why cycles fail:** A cycle ($A \rightarrow B \rightarrow A$) creates a deadlock where every course in the cycle waits on another, making topological ordering impossible.

## 3. Chosen Algorithm & Justification
* **Algorithm:** **Kahn's Algorithm (BFS Topological Sort with In-Degrees)**.
* **Why it fits:** Courses with `inDegree == 0` have no unmet prerequisites and can be taken immediately. Removing them unlocks dependent courses iteratively without recursion stack overhead.

## 4. Step-by-Step Worked Trace

### Possible Schedule (Acyclic)
`numCourses = 4`, `prerequisites = [[1,0], [2,0], [3,1], [3,2]]`
```text
(0) ──> (1) ──> (3)
 └───> (2) ───┘
```
* **Init:** `inDegree = [0, 1, 1, 2]`, `Queue = [0]`, `completed = 0`
* **Step 1:** Pop `0` (`completed = 1`), decrement `1, 2` $\rightarrow$ `inDegree = [0, 0, 0, 2]`, `Queue = [1, 2]`
* **Step 2:** Pop `1` (`completed = 2`), decrement `3` $\rightarrow$ `inDegree[3] = 1`
* **Step 3:** Pop `2` (`completed = 3`), decrement `3` $\rightarrow$ `inDegree[3] = 0`, `Queue = [3]`
* **Step 4:** Pop `3` (`completed = 4`), `Queue = []`
* **Result:** `completed == 4` $\rightarrow$ `true`

### Impossible Schedule (Cyclic)
`numCourses = 3`, `prerequisites = [[1,0], [2,1], [1,2]]`
```text
(0) ──> (1) ⇄ (2)
```
* **Init:** `inDegree = [0, 2, 1]`, `Queue = [0]`, `completed = 0`
* **Step 1:** Pop `0` (`completed = 1`), decrement `1` $\rightarrow$ `inDegree = [0, 1, 1]`, `Queue = []`
* **Result:** Queue is empty while `completed (1) < 3` (nodes `1` and `2` remain locked in a cycle) $\rightarrow$ `false`

## 5. Correctness
* A node enters the queue iff all its prerequisites have been completed (`inDegree == 0`).
* In a DAG, at least one unprocessed node always has `inDegree == 0`, so all $V$ nodes are visited (`completed == V`). In a cyclic graph, nodes inside or downstream of a cycle never reach `inDegree == 0`, terminating with `completed < V`.

## 6. Complexity
* **Time:** $O(V + E)$ — building the adjacency list takes $O(E)$, and each vertex and edge is processed once during BFS.
* **Auxiliary Space:** $O(V + E)$ — adjacency list stores $V$ lists and $E$ edges; `inDegree` and `queue` take $O(V)$ each.

## 7. Edge Cases & Tests
* **No prerequisites:** `3, []` $\rightarrow$ `true`
* **Self-loop:** `2, [[0, 0]]` $\rightarrow$ `false`
* **2-node cycle:** `2, [[1, 0], [0, 1]]` $\rightarrow$ `false`
* **Disconnected chains:** `4, [[1, 0], [3, 2]]` $\rightarrow$ `true`

## 8. Evidence & Video
* **Code:** [`Solution.dart`](./Solution.dart)
* **LeetCode Accepted:** ![Accepted](./accepted.png)
* **Video Walkthrough:** [Watch Video](https://your-video-link-here)

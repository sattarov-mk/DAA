import 'dart:collection';

class Solution {
  int orangesRotting(List<List<int>> grid) {
    final int rows = grid.length;
    final int cols = grid[0].length;
    final Queue<List<int>> queue = Queue<List<int>>();
    int freshCount = 0;

    // 1. Добавляем все изначально гнилые апельсины и считаем свежие
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c] == 2) {
          queue.add([r, c]);
        } else if (grid[r][c] == 1) {
          freshCount++;
        }
      }
    }

    if (freshCount == 0) return 0;

    int minutes = 0;
    const List<List<int>> dirs = [
      [-1, 0],
      [1, 0],
      [0, -1],
      [0, 1],
    ];

    // 2. Поуровневый BFS
    while (queue.isNotEmpty && freshCount > 0) {
      final int levelSize = queue.length;
      minutes++;

      for (int i = 0; i < levelSize; i++) {
        final List<int> curr = queue.removeFirst();
        for (final List<int> d in dirs) {
          final int nr = curr[0] + d[0];
          final int nc = curr[1] + d[1];

          if (nr >= 0 &&
              nc >= 0 &&
              nr < rows &&
              nc < cols &&
              grid[nr][nc] == 1) {
            grid[nr][nc] = 2;
            freshCount--;
            queue.add([nr, nc]);
          }
        }
      }
    }

    return freshCount == 0 ? minutes : -1;
  }
}

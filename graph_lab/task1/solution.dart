class Solution {
  int numIslands(List<List<String>> grid) {
    if (grid.isEmpty || grid[0].isEmpty) return 0;

    final int rows = grid.length;
    final int cols = grid[0].length;
    int islands = 0;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c] == '1') {
          islands++;
          _dfs(grid, r, c);
        }
      }
    }
    return islands;
  }

  void _dfs(List<List<String>> grid, int r, int c) {
    final int rows = grid.length;
    final int cols = grid[0].length;

    if (r < 0 || c < 0 || r >= rows || c >= cols || grid[r][c] == '0') {
      return;
    }

    // Помечаем клетку как посещенную (in-place)
    grid[r][c] = '0';

    _dfs(grid, r - 1, c);
    _dfs(grid, r + 1, c);
    _dfs(grid, r, c - 1);
    _dfs(grid, r, c + 1);
  }
}

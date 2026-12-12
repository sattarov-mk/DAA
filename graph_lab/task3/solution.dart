import 'dart:collection';

class Solution {
  bool canFinish(int numCourses, List<List<int>> prerequisites) {
    final List<List<int>> adj = List.generate(numCourses, (_) => <int>[]);
    final List<int> inDegree = List.filled(numCourses, 0);


    
    for (final List<int> pair in prerequisites) {
      final int course = pair[0];
      final int prereq = pair[1];
      adj[prereq].add(course);
      inDegree[course]++;
    }

    final Queue<int> queue = Queue<int>();
    for (int i = 0; i < numCourses; i++) {
      if (inDegree[i] == 0) {
        queue.add(i);
      }
    }

    int completedCourses = 0;
    while (queue.isNotEmpty) {
      final int curr = queue.removeFirst();
      completedCourses++;

      for (final int nextCourse in adj[curr]) {
        inDegree[nextCourse]--;
        if (inDegree[nextCourse] == 0) {
          queue.add(nextCourse);
        }
      }
    }

    return completedCourses == numCourses;
  }
}

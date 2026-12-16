import '../models/task.dart';
import '../models/task_category.dart';

/// The sample day the app opens with on a fresh install, so the dashboard is
/// never an empty shell during a demo. Times are relative to [day].
List<Task> demoTasksFor(DateTime day, {DateTime? createdAt}) {
  final stamp = createdAt ?? day;
  Task task({
    required String id,
    required String title,
    required int hour,
    required int minute,
    required TaskCategory category,
    bool completed = false,
    String description = '',
  }) {
    return Task(
      id: id,
      title: title,
      description: description,
      dueAt: DateTime(day.year, day.month, day.day, hour, minute),
      category: category,
      completed: completed,
      createdAt: stamp,
      completedAt: completed ? DateTime(day.year, day.month, day.day, hour, minute) : null,
    );
  }

  return [
    task(
      id: 'demo-read-chapter-6',
      title: 'Read chapter 6',
      hour: 8,
      minute: 30,
      category: TaskCategory.study,
      completed: true,
    ),
    task(
      id: 'demo-plan-week',
      title: 'Plan the weekly schedule',
      hour: 9,
      minute: 0,
      category: TaskCategory.personal,
      completed: true,
    ),
    task(
      id: 'demo-economics',
      title: 'Prepare economics presentation',
      hour: 10,
      minute: 0,
      category: TaskCategory.study,
      description: 'Outline the key findings, update the slides and rehearse '
          'the 10-minute presentation.',
    ),
    task(
      id: 'demo-research-proposal',
      title: 'Submit research proposal',
      hour: 11,
      minute: 59,
      category: TaskCategory.study,
    ),
    task(
      id: 'demo-status-update',
      title: 'Send project status update',
      hour: 14,
      minute: 0,
      category: TaskCategory.work,
    ),
    task(
      id: 'demo-statistics',
      title: 'Review statistics notes',
      hour: 19,
      minute: 0,
      category: TaskCategory.study,
    ),
  ];
}

import 'package:flutter_test/flutter_test.dart';
import 'package:it_management_portal/data/repositories/task_repository.dart';
import 'package:it_management_portal/features/task_management/task_list_state.dart';
import 'package:it_management_portal/models/task_enums.dart';

void main() {
  group('TaskRepository.buildFilter', () {
    test('no filter when nothing is chosen', () {
      expect(TaskRepository.buildFilter(), isNull);
    });

    test('one status', () {
      expect(
        TaskRepository.buildFilter(statuses: ['New']),
        "fields/Status eq 'New'",
      );
    });

    test('several statuses are alternatives', () {
      expect(
        TaskRepository.buildFilter(statuses: ['New', 'In Progress']),
        "(fields/Status eq 'New' or fields/Status eq 'In Progress')",
      );
    });

    test('statuses and my tasks are both required', () {
      expect(
        TaskRepository.buildFilter(
          statuses: ['New', 'Accepted'],
          assignedEmployeeId: 'EMP-0002',
        ),
        "(fields/Status eq 'New' or fields/Status eq 'Accepted') "
        "and fields/AssignedEmployeeID eq 'EMP-0002'",
      );
    });

    test('a quote in a value is doubled', () {
      expect(
        TaskRepository.buildFilter(assignedEmployeeId: "O'Neil"),
        "fields/AssignedEmployeeID eq 'O''Neil'",
      );
    });
  });

  test('the task list starts with no status chosen (all statuses)', () {
    expect(const TaskListState().statusFilter, isEmpty);
    final s = const TaskListState()
        .copyWith(statusFilter: {TaskStatus.newTask, TaskStatus.accepted});
    expect(s.statusFilter, hasLength(2));
    // copyWith without the filter keeps it.
    expect(s.copyWith(mineOnly: true).statusFilter, hasLength(2));
  });
}

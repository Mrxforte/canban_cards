import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:canban_cards/domain/entities/task.dart';
import 'package:canban_cards/domain/repositories/task_repository.dart';
import 'package:canban_cards/domain/usecases/get_tasks.dart';

// Mock class
class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late GetTasks usecase;
  late MockTaskRepository mockRepository;

  setUp(() {
    mockRepository = MockTaskRepository();
    usecase = GetTasks(mockRepository);
  });

  final tTasks = [
    Task(id: 1, name: 'Task 1', columnId: 1, order: 0),
    Task(id: 2, name: 'Task 2', columnId: 1, order: 1),
  ];

  test('should get tasks from repository', () async {
    // Arrange
    when(mockRepository.getTasks()).thenAnswer((_) async => tTasks);

    // Act
    final result = await usecase();

    // Assert
    expect(result, tTasks);
    verify(mockRepository.getTasks());
    verifyNoMoreInteractions(mockRepository);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bazario/core/state/workiva_state.dart';
import 'package:bazario/data/models/follow_up_entry.dart';
import 'package:bazario/data/models/workshop_category.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('WorkivaState initializes with seeded organizers and follow-ups',
      () async {
    final state = WorkivaState();
    await state.initialize();

    expect(state.isLoading, isFalse);
    expect(state.organizers.length, 5);
    expect(state.followUps.length, 3);
    expect(state.activeOrganizersCount, 2);
  });

  test('WorkivaState adds, updates status, and deletes organizer', () async {
    final state = WorkivaState();
    await state.initialize();

    await state.addOrganizer(
      name: 'Nadia Chen',
      workshopTitle: 'Community Electronics Bench',
      category: WorkshopCategory.tech,
      neighbourhood: 'Westgate',
      contactInfo: 'nadia@community.local',
      status: OrganizerStatus.active,
      notes: 'Open Thursday evenings.',
    );

    expect(state.organizers.length, 6);
    final created = state.organizers.first;
    expect(created.name, 'Nadia Chen');

    await state.updateOrganizerStatus(
      created.id,
      OrganizerStatus.needsFollowUp,
    );
    expect(state.organizers.first.status, OrganizerStatus.needsFollowUp);

    await state.deleteOrganizer(created.id);
    expect(state.organizers.length, 5);
  });

  test('WorkivaState logs follow-up and updates progress status', () async {
    final state = WorkivaState();
    await state.initialize();

    await state.addFollowUp(
      title: 'Arrange extension cords',
      organizerName: 'Priya Nair',
      neighbourhood: 'Maple Park',
      details: 'Need 3 heavy-duty cords.',
      status: FollowUpStatus.open,
      priority: 4,
    );

    expect(state.followUps.length, 4);
    final created = state.followUps.first;
    await state.updateFollowUpStatus(created.id, FollowUpStatus.resolved);
    expect(state.followUps.first.status, FollowUpStatus.resolved);
  });
}

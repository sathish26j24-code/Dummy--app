import '../models/follow_up_entry.dart';
import '../models/workshop_category.dart';
import '../models/workshop_organizer.dart';

/// Initial offline-first neighbourhood workshop organizer records for Workiva.
class WorkivaSeed {
  WorkivaSeed._();

  static final DateTime _baseDate = DateTime(2026, 12, 20, 10, 0);

  static List<WorkshopOrganizer> get organizers => [
        WorkshopOrganizer(
          id: 'org_1',
          name: 'Elena Rostova',
          workshopTitle: 'Oakwood Tool Library & Woodshop',
          category: WorkshopCategory.repair,
          neighbourhood: 'Oakwood North',
          contactInfo: 'elena.oakwood@community.local • Sat 9am–1pm',
          status: OrganizerStatus.active,
          notes:
              'Runs weekend furniture & cabinet repair clinics. Needs 2 extra clamps and volunteers for January intake.',
          updatedAt: _baseDate,
          isVerified: true,
        ),
        WorkshopOrganizer(
          id: 'org_2',
          name: 'Marcus Vance',
          workshopTitle: 'Elm Street Bike & Mobility Clinic',
          category: WorkshopCategory.repair,
          neighbourhood: 'Elm District',
          contactInfo: 'marcus.bikes@community.local • Sun 10am–2pm',
          status: OrganizerStatus.scheduled,
          notes:
              'Next brake & tire tune-up session scheduled at the Elm Community Courtyard.',
          updatedAt: _baseDate.subtract(const Duration(days: 1)),
          isVerified: true,
        ),
        WorkshopOrganizer(
          id: 'org_3',
          name: 'Priya Nair',
          workshopTitle: 'Maple Hall Soldering & Appliance Fix',
          category: WorkshopCategory.tech,
          neighbourhood: 'Maple Park',
          contactInfo: 'priya.fixit@community.local • Wed 6pm–8pm',
          status: OrganizerStatus.needsFollowUp,
          notes:
              'Waiting on confirmation from Maple Hall caretaker for extra power strips and bench space.',
          updatedAt: _baseDate.subtract(const Duration(days: 2)),
          isVerified: true,
        ),
        WorkshopOrganizer(
          id: 'org_4',
          name: 'Hannah Lindqvist',
          workshopTitle: 'Mending & Loom Textile Circle',
          category: WorkshopCategory.crafts,
          neighbourhood: 'Riverside',
          contactInfo: 'hannah.textiles@community.local • Thu 5pm–7pm',
          status: OrganizerStatus.active,
          notes:
              'Teaches visible mending, zipper replacement, and sewing machine basics for neighbours.',
          updatedAt: _baseDate.subtract(const Duration(days: 3)),
          isVerified: false,
        ),
        WorkshopOrganizer(
          id: 'org_5',
          name: 'Mateo Silva',
          workshopTitle: 'Cedar Grove Compost & Tool Care',
          category: WorkshopCategory.garden,
          neighbourhood: 'Cedar Grove',
          contactInfo: 'mateo.garden@community.local • Sat 8am–11am',
          status: OrganizerStatus.paused,
          notes:
              'Paused for winter frost; resuming spring raised-bed and pruning workshops in March.',
          updatedAt: _baseDate.subtract(const Duration(days: 5)),
          isVerified: true,
        ),
      ];

  static List<FollowUpEntry> get followUps => [
        FollowUpEntry(
          id: 'fu_1',
          title: 'Confirm Maple Hall power strips for Jan clinic',
          organizerName: 'Priya Nair',
          neighbourhood: 'Maple Park',
          details:
              'Call caretaker before Friday to confirm 4 surge-protected strips and 2 folding tables.',
          status: FollowUpStatus.open,
          priority: 5,
          updatedAt: _baseDate,
        ),
        FollowUpEntry(
          id: 'fu_2',
          title: 'Source spare bike inner tubes (26" & 700c)',
          organizerName: 'Marcus Vance',
          neighbourhood: 'Elm District',
          details:
              'Coordinate with local bike shop for donated patch kits and tubes ahead of Sunday clinic.',
          status: FollowUpStatus.inProgress,
          priority: 4,
          updatedAt: _baseDate.subtract(const Duration(days: 1)),
        ),
        FollowUpEntry(
          id: 'fu_3',
          title: 'Post Oakwood Saturday sign-up sheet',
          organizerName: 'Elena Rostova',
          neighbourhood: 'Oakwood North',
          details:
              'Shared printed flyer at the library board and updated resident group chat.',
          status: FollowUpStatus.resolved,
          priority: 3,
          updatedAt: _baseDate.subtract(const Duration(days: 2)),
        ),
      ];
}

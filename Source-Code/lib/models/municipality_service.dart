/// Represents a single municipal service guide presented in Urbania.
class MunicipalityService {
  const MunicipalityService({
    required this.id,
    required this.title,
    required this.department,
    required this.summary,
    required this.eligibility,
    required this.steps,
    required this.requiredDocuments,
    required this.estimatedTimeline,
    required this.feeSummary,
    required this.officialReferenceLabel,
    required this.officialReferenceUrl,
  });

  /// Stable identifier used for bookmarks and checklist persistence.
  final String id;

  /// Human-readable service title shown in lists and detail headers.
  final String title;

  /// Responsible municipal department.
  final String department;

  /// Brief overview of what the service covers.
  final String summary;

  /// Who is eligible to apply for the service.
  final String eligibility;

  /// Numbered step-by-step instructions to complete the procedure.
  final List<String> steps;

  /// Documents commonly required when submitting an application.
  final List<String> requiredDocuments;

  /// Estimated turnaround note (verify exact timing with local ULB).
  final String estimatedTimeline;

  /// Fee guidance note (verify current rates with local ULB).
  final String feeSummary;

  /// Display label for the official government reference portal.
  final String officialReferenceLabel;

  /// URL for the official government reference portal.
  final String officialReferenceUrl;
}

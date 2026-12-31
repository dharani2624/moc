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

  final String id;
  final String title;
  final String department;
  final String summary;
  final String eligibility;
  final List<String> steps;
  final List<String> requiredDocuments;
  final String estimatedTimeline;
  final String feeSummary;
  final String officialReferenceLabel;
  final String officialReferenceUrl;
}

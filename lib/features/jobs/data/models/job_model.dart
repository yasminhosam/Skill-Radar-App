class Job {
  final String title;
  final String excerpt;
  final String companyName;
  final String? companyLogo;
  final String employmentType;
  final List<String> seniority;
  final List<String> categories;
  final List<String> parentCategories;
  final List<String> locationRestrictions;
  final num? minSalary;
  final num? maxSalary;
  final String? currency;
  final String? salaryPeriod;
  final int? pubDate;
  final String description;
  final String applicationLink;
  final String guid;

  const Job({
    required this.title,
    required this.excerpt,
    required this.companyName,
    this.companyLogo,
    required this.employmentType,
    required this.seniority,
    required this.categories,
    required this.parentCategories,
    required this.locationRestrictions,
    this.minSalary,
    this.maxSalary,
    this.currency,
    this.salaryPeriod,
    this.pubDate,
    required this.description,
    required this.applicationLink,
    required this.guid,
  });

  static List<String> _stringList(dynamic value) =>
      (value as List?)?.map((e) => e.toString()).toList() ?? const [];

  factory Job.fromJson(Map<String, dynamic> json) {
    final logo = json['companyLogo'] as String?;
    return Job(
      title: json['title'] as String? ?? '',
      excerpt: json['excerpt'] as String? ?? '',
      companyName: json['companyName'] as String? ?? '',
      companyLogo: (logo == null || logo.isEmpty) ? null : logo,
      employmentType: json['employmentType'] as String? ?? '',
      seniority: _stringList(json['seniority']),
      categories: _stringList(json['categories']),
      parentCategories: _stringList(json['parentCategories']),
      locationRestrictions: _stringList(json['locationRestrictions']),
      minSalary: json['minSalary'] as num?,
      maxSalary: json['maxSalary'] as num?,
      currency: json['currency'] as String?,
      salaryPeriod: json['salaryPeriod'] as String?,
      pubDate: (json['pubDate'] as num?)?.toInt(),
      description: json['description'] as String? ?? '',
      applicationLink: json['applicationLink'] as String? ?? '',
      guid: json['guid'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'excerpt': excerpt,
    'companyName': companyName,
    'companyLogo': companyLogo,
    'employmentType': employmentType,
    'seniority': seniority,
    'categories': categories,
    'parentCategories': parentCategories,
    'locationRestrictions': locationRestrictions,
    'minSalary': minSalary,
    'maxSalary': maxSalary,
    'currency': currency,
    'salaryPeriod': salaryPeriod,
    'pubDate': pubDate,
    'description': description,
    'applicationLink': applicationLink,
    'guid': guid,
  };
}
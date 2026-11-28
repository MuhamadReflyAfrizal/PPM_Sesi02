/// Immutable student profile model.
class StudentProfile {
  final String name;
  final String nim;
  final String programClass;
  final int starCount;

  const StudentProfile({
    required this.name,
    required this.nim,
    required this.programClass,
    this.starCount = 5,
  });

  factory StudentProfile.defaultStudent() => const StudentProfile(
        name: 'Muhamad Refly Afrizal',
        nim: '20240040150',
        programClass: 'Teknik Informatika - TI24D',
        starCount: 5,
      );
}

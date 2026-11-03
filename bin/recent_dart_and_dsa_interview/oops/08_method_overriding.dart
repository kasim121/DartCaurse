// Method overriding
// A subclass overrides an inherited instance method with its own behavior.
// `@override` documents intent and helps the analyzer catch mistakes.
class Report {
  void generate() => print('General report');
}
class LeaveReport extends Report {
  @override
  void generate() => print('Employee leave report');
}
void main() {
  Report report = LeaveReport();
  report.generate();
}

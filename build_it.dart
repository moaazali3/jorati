import 'dart:io';

void main() async {
  // Try running the pub script using dart run directly
  final result = await Process.start(
    'dart',
    ['run', 'build_runner', 'build', '--delete-conflicting-outputs'],
  );
  result.stdout.listen(stdout.add);
  result.stderr.listen(stderr.add);
  final exitCode = await result.exitCode;
  stdout.writeln('Exit code: $exitCode');
}

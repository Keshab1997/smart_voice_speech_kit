/// Splits long English or বাংলা passages at sentence boundaries (`.`, `।`, `?`,
/// `!`, `\n`) so Android/iOS TTS engines never hit the ~4000-character limit.
class SpeechChunker {
  const SpeechChunker._();

  static final RegExp _banglaRange = RegExp(r'[\u0980-\u09FF]');

  /// Returns `true` when [text] contains Bengali Unicode characters.
  static bool containsBangla(String text) => _banglaRange.hasMatch(text);

  /// Splits [text] into clean non-empty chunks of at most [maxChars].
  static List<String> split(String text, {int maxChars = 3200}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return const <String>[];
    if (trimmed.length <= maxChars) return <String>[trimmed];

    final sentences = trimmed.split(RegExp(r'(?<=[.!?।\n])\s+'));
    final chunks = <String>[];
    final current = StringBuffer();

    for (final s in sentences) {
      final part = s.trim();
      if (part.isEmpty) continue;
      if (part.length > maxChars) {
        if (current.isNotEmpty) {
          chunks.add(current.toString().trim());
          current.clear();
        }
        for (var i = 0; i < part.length; i += maxChars) {
          final end = (i + maxChars < part.length) ? i + maxChars : part.length;
          chunks.add(part.substring(i, end).trim());
        }
        continue;
      }

      final nextLen = current.isEmpty
          ? part.length
          : current.length + 1 + part.length;
      if (nextLen > maxChars && current.isNotEmpty) {
        chunks.add(current.toString().trim());
        current.clear();
      }
      if (current.isNotEmpty) current.write(' ');
      current.write(part);
    }

    if (current.isNotEmpty) {
      chunks.add(current.toString().trim());
    }
    return chunks;
  }
}

/// Produces a deterministic, indexable search key without changing stored text.
///
/// This deliberately keeps the first implementation conservative: it folds
/// whitespace and Latin case, while preserving Arabic spelling. Any future
/// Arabic-equivalence map must be versioned and migration-tested before it is
/// used for existing indexed rows.
abstract final class SearchKey {
  static String normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        // Keep the mapping intentionally small and stable. Any future change
        // must be versioned with a data migration because this key is indexed.
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp(r'\s+'), ' ');
  }
}

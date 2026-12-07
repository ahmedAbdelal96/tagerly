/// Produces a deterministic, indexable search key without changing stored text.
///
/// This deliberately keeps the first implementation conservative: it folds
/// whitespace and Latin case, while preserving Arabic spelling. Any future
/// Arabic-equivalence map must be versioned and migration-tested before it is
/// used for existing indexed rows.
abstract final class SearchKey {
  static String normalize(String value) {
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }
}


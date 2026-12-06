import 'package:flutter/foundation.dart';

/// Stable keyset cursor using a primary sort key and unique tie-breaker ID.
@immutable
final class KeysetCursor {
  const KeysetCursor({required this.sortKey, required this.tieBreakerId});

  final int sortKey;
  final int tieBreakerId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KeysetCursor &&
          sortKey == other.sortKey &&
          tieBreakerId == other.tieBreakerId;

  @override
  int get hashCode => Object.hash(sortKey, tieBreakerId);
}

/// Bounded page result returned by keyset-paginated queries.
@immutable
final class KeysetPage<T> {
  const KeysetPage({
    required this.items,
    required this.nextCursor,
    required this.hasMore,
  });

  final List<T> items;
  final KeysetCursor? nextCursor;
  final bool hasMore;
}

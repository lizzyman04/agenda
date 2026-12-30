part of 'item_repository_impl.dart';

/// The calendar read of [ItemRepositoryImpl], a mixin like
/// `_ItemRepositoryImplQueries`.
mixin _ItemRepositoryImplCalendar {
  ItemDao get _dao;
  ItemMapper get _mapper;

  AsyncResult<List<Item>> getCalendarItems({
    required DateTime from,
    required DateTime toExclusive,
  }) async {
    try {
      final models = await _dao.findForCalendar(from, toExclusive);
      return Success<List<Item>>(models.map(_mapper.toDomain).toList());
    } on Object catch (e) {
      return Err<List<Item>>(DatabaseFailure('getCalendarItems failed: $e'));
    }
  }
}

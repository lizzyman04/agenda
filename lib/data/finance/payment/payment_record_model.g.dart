// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_record_model.dart';

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const PaymentRecordModelSchema = Schema(
  name: r'PaymentRecordModel',
  id: -1428446547153812360,
  properties: {
    r'amountCents': PropertySchema(
      id: 0,
      name: r'amountCents',
      type: IsarType.long,
    ),
    r'date': PropertySchema(id: 1, name: r'date', type: IsarType.dateTime),
    r'dueDate': PropertySchema(
      id: 2,
      name: r'dueDate',
      type: IsarType.dateTime,
    ),
    r'expectedCents': PropertySchema(
      id: 3,
      name: r'expectedCents',
      type: IsarType.long,
    ),
    r'isPartial': PropertySchema(
      id: 4,
      name: r'isPartial',
      type: IsarType.bool,
    ),
    r'transactionId': PropertySchema(
      id: 5,
      name: r'transactionId',
      type: IsarType.long,
    ),
  },

  estimateSize: _paymentRecordModelEstimateSize,
  serialize: _paymentRecordModelSerialize,
  deserialize: _paymentRecordModelDeserialize,
  deserializeProp: _paymentRecordModelDeserializeProp,
);

int _paymentRecordModelEstimateSize(
  PaymentRecordModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _paymentRecordModelSerialize(
  PaymentRecordModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amountCents);
  writer.writeDateTime(offsets[1], object.date);
  writer.writeDateTime(offsets[2], object.dueDate);
  writer.writeLong(offsets[3], object.expectedCents);
  writer.writeBool(offsets[4], object.isPartial);
  writer.writeLong(offsets[5], object.transactionId);
}

PaymentRecordModel _paymentRecordModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PaymentRecordModel();
  object.amountCents = reader.readLong(offsets[0]);
  object.date = reader.readDateTime(offsets[1]);
  object.dueDate = reader.readDateTime(offsets[2]);
  object.expectedCents = reader.readLongOrNull(offsets[3]);
  object.isPartial = reader.readBool(offsets[4]);
  object.transactionId = reader.readLongOrNull(offsets[5]);
  return object;
}

P _paymentRecordModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension PaymentRecordModelQueryFilter
    on QueryBuilder<PaymentRecordModel, PaymentRecordModel, QFilterCondition> {
  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  amountCentsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amountCents', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  amountCentsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amountCents',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  amountCentsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amountCents',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  amountCentsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amountCents',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'date', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'date',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'date',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'date',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dueDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dueDate', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dueDateGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dueDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dueDateLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dueDate',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  dueDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dueDate',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'expectedCents'),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'expectedCents'),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'expectedCents', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'expectedCents',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'expectedCents',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  expectedCentsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'expectedCents',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  isPartialEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isPartial', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'transactionId'),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'transactionId'),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'transactionId', value: value),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'transactionId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'transactionId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PaymentRecordModel, PaymentRecordModel, QAfterFilterCondition>
  transactionIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'transactionId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PaymentRecordModelQueryObject
    on QueryBuilder<PaymentRecordModel, PaymentRecordModel, QFilterCondition> {}

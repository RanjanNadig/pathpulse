// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_summary.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDailySummaryCollection on Isar {
  IsarCollection<DailySummary> get dailySummarys => this.collection();
}

const DailySummarySchema = CollectionSchema(
  name: r'DailySummary',
  id: -8264136505301072183,
  properties: {
    r'date': PropertySchema(
      id: 0,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'distanceGoalAchieved': PropertySchema(
      id: 1,
      name: r'distanceGoalAchieved',
      type: IsarType.bool,
    ),
    r'formattedDistance': PropertySchema(
      id: 2,
      name: r'formattedDistance',
      type: IsarType.string,
    ),
    r'formattedDuration': PropertySchema(
      id: 3,
      name: r'formattedDuration',
      type: IsarType.string,
    ),
    r'sessionCount': PropertySchema(
      id: 4,
      name: r'sessionCount',
      type: IsarType.long,
    ),
    r'stepGoalAchieved': PropertySchema(
      id: 5,
      name: r'stepGoalAchieved',
      type: IsarType.bool,
    ),
    r'totalCalories': PropertySchema(
      id: 6,
      name: r'totalCalories',
      type: IsarType.double,
    ),
    r'totalDistanceInMeters': PropertySchema(
      id: 7,
      name: r'totalDistanceInMeters',
      type: IsarType.double,
    ),
    r'totalDurationInSeconds': PropertySchema(
      id: 8,
      name: r'totalDurationInSeconds',
      type: IsarType.long,
    ),
    r'totalSteps': PropertySchema(
      id: 9,
      name: r'totalSteps',
      type: IsarType.long,
    )
  },
  estimateSize: _dailySummaryEstimateSize,
  serialize: _dailySummarySerialize,
  deserialize: _dailySummaryDeserialize,
  deserializeProp: _dailySummaryDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _dailySummaryGetId,
  getLinks: _dailySummaryGetLinks,
  attach: _dailySummaryAttach,
  version: '3.1.0+1',
);

int _dailySummaryEstimateSize(
  DailySummary object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.formattedDistance.length * 3;
  bytesCount += 3 + object.formattedDuration.length * 3;
  return bytesCount;
}

void _dailySummarySerialize(
  DailySummary object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.date);
  writer.writeBool(offsets[1], object.distanceGoalAchieved);
  writer.writeString(offsets[2], object.formattedDistance);
  writer.writeString(offsets[3], object.formattedDuration);
  writer.writeLong(offsets[4], object.sessionCount);
  writer.writeBool(offsets[5], object.stepGoalAchieved);
  writer.writeDouble(offsets[6], object.totalCalories);
  writer.writeDouble(offsets[7], object.totalDistanceInMeters);
  writer.writeLong(offsets[8], object.totalDurationInSeconds);
  writer.writeLong(offsets[9], object.totalSteps);
}

DailySummary _dailySummaryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DailySummary();
  object.date = reader.readDateTime(offsets[0]);
  object.distanceGoalAchieved = reader.readBool(offsets[1]);
  object.id = id;
  object.sessionCount = reader.readLong(offsets[4]);
  object.stepGoalAchieved = reader.readBool(offsets[5]);
  object.totalCalories = reader.readDouble(offsets[6]);
  object.totalDistanceInMeters = reader.readDouble(offsets[7]);
  object.totalDurationInSeconds = reader.readLong(offsets[8]);
  object.totalSteps = reader.readLong(offsets[9]);
  return object;
}

P _dailySummaryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _dailySummaryGetId(DailySummary object) {
  return object.id ?? Isar.autoIncrement;
}

List<IsarLinkBase<dynamic>> _dailySummaryGetLinks(DailySummary object) {
  return [];
}

void _dailySummaryAttach(
    IsarCollection<dynamic> col, Id id, DailySummary object) {
  object.id = id;
}

extension DailySummaryQueryWhereSort
    on QueryBuilder<DailySummary, DailySummary, QWhere> {
  QueryBuilder<DailySummary, DailySummary, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DailySummaryQueryWhere
    on QueryBuilder<DailySummary, DailySummary, QWhereClause> {
  QueryBuilder<DailySummary, DailySummary, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension DailySummaryQueryFilter
    on QueryBuilder<DailySummary, DailySummary, QFilterCondition> {
  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> dateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      distanceGoalAchievedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'distanceGoalAchieved',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'formattedDistance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formattedDistance',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDistance',
        value: '',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDistanceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formattedDistance',
        value: '',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'formattedDuration',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formattedDuration',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDuration',
        value: '',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      formattedDurationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formattedDuration',
        value: '',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> idIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      idIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> idEqualTo(
      Id? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> idGreaterThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> idLessThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition> idBetween(
    Id? lower,
    Id? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      sessionCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sessionCount',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      sessionCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sessionCount',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      sessionCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sessionCount',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      sessionCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sessionCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      stepGoalAchievedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stepGoalAchieved',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalCaloriesEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalCalories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalCaloriesGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalCalories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalCaloriesLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalCalories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalCaloriesBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalCalories',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDistanceInMetersEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalDistanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDistanceInMetersGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalDistanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDistanceInMetersLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalDistanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDistanceInMetersBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalDistanceInMeters',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDurationInSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDurationInSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDurationInSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalDurationInSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalDurationInSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalStepsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalSteps',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalStepsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalSteps',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalStepsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalSteps',
        value: value,
      ));
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterFilterCondition>
      totalStepsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalSteps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension DailySummaryQueryObject
    on QueryBuilder<DailySummary, DailySummary, QFilterCondition> {}

extension DailySummaryQueryLinks
    on QueryBuilder<DailySummary, DailySummary, QFilterCondition> {}

extension DailySummaryQuerySortBy
    on QueryBuilder<DailySummary, DailySummary, QSortBy> {
  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByDistanceGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceGoalAchieved', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByDistanceGoalAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceGoalAchieved', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByFormattedDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByFormattedDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByFormattedDuration() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByFormattedDurationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> sortBySessionCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionCount', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortBySessionCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionCount', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByStepGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stepGoalAchieved', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByStepGoalAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stepGoalAchieved', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> sortByTotalCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCalories', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCalories', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDistanceInMeters', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalDistanceInMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDistanceInMeters', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDurationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDurationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> sortByTotalSteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSteps', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      sortByTotalStepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSteps', Sort.desc);
    });
  }
}

extension DailySummaryQuerySortThenBy
    on QueryBuilder<DailySummary, DailySummary, QSortThenBy> {
  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByDistanceGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceGoalAchieved', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByDistanceGoalAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceGoalAchieved', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByFormattedDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByFormattedDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByFormattedDuration() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByFormattedDurationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenBySessionCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionCount', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenBySessionCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sessionCount', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByStepGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stepGoalAchieved', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByStepGoalAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stepGoalAchieved', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenByTotalCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCalories', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCalories', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDistanceInMeters', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalDistanceInMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDistanceInMeters', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDurationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalDurationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy> thenByTotalSteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSteps', Sort.asc);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QAfterSortBy>
      thenByTotalStepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSteps', Sort.desc);
    });
  }
}

extension DailySummaryQueryWhereDistinct
    on QueryBuilder<DailySummary, DailySummary, QDistinct> {
  QueryBuilder<DailySummary, DailySummary, QDistinct> distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByDistanceGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'distanceGoalAchieved');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByFormattedDistance({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formattedDistance',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByFormattedDuration({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formattedDuration',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct> distinctBySessionCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sessionCount');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByStepGoalAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stepGoalAchieved');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByTotalCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalCalories');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByTotalDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalDistanceInMeters');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct>
      distinctByTotalDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalDurationInSeconds');
    });
  }

  QueryBuilder<DailySummary, DailySummary, QDistinct> distinctByTotalSteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalSteps');
    });
  }
}

extension DailySummaryQueryProperty
    on QueryBuilder<DailySummary, DailySummary, QQueryProperty> {
  QueryBuilder<DailySummary, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DailySummary, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<DailySummary, bool, QQueryOperations>
      distanceGoalAchievedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'distanceGoalAchieved');
    });
  }

  QueryBuilder<DailySummary, String, QQueryOperations>
      formattedDistanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formattedDistance');
    });
  }

  QueryBuilder<DailySummary, String, QQueryOperations>
      formattedDurationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formattedDuration');
    });
  }

  QueryBuilder<DailySummary, int, QQueryOperations> sessionCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sessionCount');
    });
  }

  QueryBuilder<DailySummary, bool, QQueryOperations>
      stepGoalAchievedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stepGoalAchieved');
    });
  }

  QueryBuilder<DailySummary, double, QQueryOperations> totalCaloriesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalCalories');
    });
  }

  QueryBuilder<DailySummary, double, QQueryOperations>
      totalDistanceInMetersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalDistanceInMeters');
    });
  }

  QueryBuilder<DailySummary, int, QQueryOperations>
      totalDurationInSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalDurationInSeconds');
    });
  }

  QueryBuilder<DailySummary, int, QQueryOperations> totalStepsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalSteps');
    });
  }
}

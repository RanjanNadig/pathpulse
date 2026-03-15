// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walk_session.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWalkSessionCollection on Isar {
  IsarCollection<WalkSession> get walkSessions => this.collection();
}

const WalkSessionSchema = CollectionSchema(
  name: r'WalkSession',
  id: 5598709616993771460,
  properties: {
    r'averagePace': PropertySchema(
      id: 0,
      name: r'averagePace',
      type: IsarType.double,
    ),
    r'calories': PropertySchema(
      id: 1,
      name: r'calories',
      type: IsarType.double,
    ),
    r'distanceInMeters': PropertySchema(
      id: 2,
      name: r'distanceInMeters',
      type: IsarType.double,
    ),
    r'durationInSeconds': PropertySchema(
      id: 3,
      name: r'durationInSeconds',
      type: IsarType.long,
    ),
    r'elevationGain': PropertySchema(
      id: 4,
      name: r'elevationGain',
      type: IsarType.double,
    ),
    r'elevationLoss': PropertySchema(
      id: 5,
      name: r'elevationLoss',
      type: IsarType.double,
    ),
    r'endTime': PropertySchema(
      id: 6,
      name: r'endTime',
      type: IsarType.dateTime,
    ),
    r'formattedDistance': PropertySchema(
      id: 7,
      name: r'formattedDistance',
      type: IsarType.string,
    ),
    r'formattedDuration': PropertySchema(
      id: 8,
      name: r'formattedDuration',
      type: IsarType.string,
    ),
    r'formattedPace': PropertySchema(
      id: 9,
      name: r'formattedPace',
      type: IsarType.string,
    ),
    r'mood': PropertySchema(
      id: 10,
      name: r'mood',
      type: IsarType.string,
    ),
    r'pauseTimes': PropertySchema(
      id: 11,
      name: r'pauseTimes',
      type: IsarType.dateTimeList,
    ),
    r'resumeTimes': PropertySchema(
      id: 12,
      name: r'resumeTimes',
      type: IsarType.dateTimeList,
    ),
    r'startTime': PropertySchema(
      id: 13,
      name: r'startTime',
      type: IsarType.dateTime,
    ),
    r'steps': PropertySchema(
      id: 14,
      name: r'steps',
      type: IsarType.long,
    ),
    r'totalPauseDurationInSeconds': PropertySchema(
      id: 15,
      name: r'totalPauseDurationInSeconds',
      type: IsarType.long,
    ),
    r'trackingMode': PropertySchema(
      id: 16,
      name: r'trackingMode',
      type: IsarType.string,
    )
  },
  estimateSize: _walkSessionEstimateSize,
  serialize: _walkSessionSerialize,
  deserialize: _walkSessionDeserialize,
  deserializeProp: _walkSessionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _walkSessionGetId,
  getLinks: _walkSessionGetLinks,
  attach: _walkSessionAttach,
  version: '3.1.0+1',
);

int _walkSessionEstimateSize(
  WalkSession object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.formattedDistance.length * 3;
  bytesCount += 3 + object.formattedDuration.length * 3;
  bytesCount += 3 + object.formattedPace.length * 3;
  {
    final value = object.mood;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.pauseTimes.length * 8;
  bytesCount += 3 + object.resumeTimes.length * 8;
  bytesCount += 3 + object.trackingMode.length * 3;
  return bytesCount;
}

void _walkSessionSerialize(
  WalkSession object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.averagePace);
  writer.writeDouble(offsets[1], object.calories);
  writer.writeDouble(offsets[2], object.distanceInMeters);
  writer.writeLong(offsets[3], object.durationInSeconds);
  writer.writeDouble(offsets[4], object.elevationGain);
  writer.writeDouble(offsets[5], object.elevationLoss);
  writer.writeDateTime(offsets[6], object.endTime);
  writer.writeString(offsets[7], object.formattedDistance);
  writer.writeString(offsets[8], object.formattedDuration);
  writer.writeString(offsets[9], object.formattedPace);
  writer.writeString(offsets[10], object.mood);
  writer.writeDateTimeList(offsets[11], object.pauseTimes);
  writer.writeDateTimeList(offsets[12], object.resumeTimes);
  writer.writeDateTime(offsets[13], object.startTime);
  writer.writeLong(offsets[14], object.steps);
  writer.writeLong(offsets[15], object.totalPauseDurationInSeconds);
  writer.writeString(offsets[16], object.trackingMode);
}

WalkSession _walkSessionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WalkSession();
  object.averagePace = reader.readDouble(offsets[0]);
  object.calories = reader.readDouble(offsets[1]);
  object.distanceInMeters = reader.readDouble(offsets[2]);
  object.durationInSeconds = reader.readLong(offsets[3]);
  object.elevationGain = reader.readDoubleOrNull(offsets[4]);
  object.elevationLoss = reader.readDoubleOrNull(offsets[5]);
  object.endTime = reader.readDateTimeOrNull(offsets[6]);
  object.id = id;
  object.mood = reader.readStringOrNull(offsets[10]);
  object.pauseTimes = reader.readDateTimeList(offsets[11]) ?? [];
  object.resumeTimes = reader.readDateTimeList(offsets[12]) ?? [];
  object.startTime = reader.readDateTime(offsets[13]);
  object.steps = reader.readLong(offsets[14]);
  object.totalPauseDurationInSeconds = reader.readLong(offsets[15]);
  object.trackingMode = reader.readString(offsets[16]);
  return object;
}

P _walkSessionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDoubleOrNull(offset)) as P;
    case 5:
      return (reader.readDoubleOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readDateTimeList(offset) ?? []) as P;
    case 12:
      return (reader.readDateTimeList(offset) ?? []) as P;
    case 13:
      return (reader.readDateTime(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readLong(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _walkSessionGetId(WalkSession object) {
  return object.id ?? Isar.autoIncrement;
}

List<IsarLinkBase<dynamic>> _walkSessionGetLinks(WalkSession object) {
  return [];
}

void _walkSessionAttach(
    IsarCollection<dynamic> col, Id id, WalkSession object) {
  object.id = id;
}

extension WalkSessionQueryWhereSort
    on QueryBuilder<WalkSession, WalkSession, QWhere> {
  QueryBuilder<WalkSession, WalkSession, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WalkSessionQueryWhere
    on QueryBuilder<WalkSession, WalkSession, QWhereClause> {
  QueryBuilder<WalkSession, WalkSession, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<WalkSession, WalkSession, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterWhereClause> idBetween(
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

extension WalkSessionQueryFilter
    on QueryBuilder<WalkSession, WalkSession, QFilterCondition> {
  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      averagePaceEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'averagePace',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      averagePaceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'averagePace',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      averagePaceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'averagePace',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      averagePaceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'averagePace',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> caloriesEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      caloriesGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      caloriesLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calories',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> caloriesBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calories',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      distanceInMetersEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'distanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      distanceInMetersGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'distanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      distanceInMetersLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'distanceInMeters',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      distanceInMetersBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'distanceInMeters',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      durationInSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'durationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      durationInSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'durationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      durationInSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'durationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      durationInSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'durationInSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'elevationGain',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'elevationGain',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'elevationGain',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'elevationGain',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'elevationGain',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationGainBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'elevationGain',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'elevationLoss',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'elevationLoss',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'elevationLoss',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'elevationLoss',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'elevationLoss',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      elevationLossBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'elevationLoss',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      endTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      endTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> endTimeEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      endTimeGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> endTimeLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> endTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDistanceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formattedDistance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDistanceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formattedDistance',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDistanceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDistance',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDistanceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formattedDistance',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDurationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formattedDuration',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDurationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formattedDuration',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDurationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedDuration',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedDurationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formattedDuration',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'formattedPace',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formattedPace',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formattedPace',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formattedPace',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      formattedPaceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formattedPace',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idEqualTo(
      Id? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> idBetween(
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

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'mood',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      moodIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'mood',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mood',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mood',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mood',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> moodIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mood',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      moodIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mood',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesElementEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pauseTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesElementGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pauseTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesElementLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pauseTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesElementBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pauseTimes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      pauseTimesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pauseTimes',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesElementEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resumeTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesElementGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'resumeTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesElementLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'resumeTimes',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesElementBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'resumeTimes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      resumeTimesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'resumeTimes',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      startTimeEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      startTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      startTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      startTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> stepsEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'steps',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      stepsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'steps',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> stepsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'steps',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition> stepsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'steps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      totalPauseDurationInSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalPauseDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      totalPauseDurationInSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalPauseDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      totalPauseDurationInSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalPauseDurationInSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      totalPauseDurationInSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalPauseDurationInSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'trackingMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'trackingMode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'trackingMode',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trackingMode',
        value: '',
      ));
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterFilterCondition>
      trackingModeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'trackingMode',
        value: '',
      ));
    });
  }
}

extension WalkSessionQueryObject
    on QueryBuilder<WalkSession, WalkSession, QFilterCondition> {}

extension WalkSessionQueryLinks
    on QueryBuilder<WalkSession, WalkSession, QFilterCondition> {}

extension WalkSessionQuerySortBy
    on QueryBuilder<WalkSession, WalkSession, QSortBy> {
  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByAveragePace() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averagePace', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByAveragePaceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averagePace', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calories', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calories', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceInMeters', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByDistanceInMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceInMeters', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByElevationGain() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationGain', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByElevationGainDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationGain', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByElevationLoss() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationLoss', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByElevationLossDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationLoss', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByFormattedDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByFormattedDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByFormattedDuration() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByFormattedDurationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByFormattedPace() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedPace', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByFormattedPaceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedPace', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByMood() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mood', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByMoodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mood', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortBySteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'steps', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByStepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'steps', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByTotalPauseDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPauseDurationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByTotalPauseDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPauseDurationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> sortByTrackingMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trackingMode', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      sortByTrackingModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trackingMode', Sort.desc);
    });
  }
}

extension WalkSessionQuerySortThenBy
    on QueryBuilder<WalkSession, WalkSession, QSortThenBy> {
  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByAveragePace() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averagePace', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByAveragePaceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averagePace', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calories', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByCaloriesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calories', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceInMeters', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByDistanceInMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distanceInMeters', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByElevationGain() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationGain', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByElevationGainDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationGain', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByElevationLoss() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationLoss', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByElevationLossDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'elevationLoss', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByFormattedDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByFormattedDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDistance', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByFormattedDuration() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByFormattedDurationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedDuration', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByFormattedPace() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedPace', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByFormattedPaceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formattedPace', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByMood() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mood', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByMoodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mood', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenBySteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'steps', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByStepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'steps', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByTotalPauseDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPauseDurationInSeconds', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByTotalPauseDurationInSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPauseDurationInSeconds', Sort.desc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy> thenByTrackingMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trackingMode', Sort.asc);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QAfterSortBy>
      thenByTrackingModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trackingMode', Sort.desc);
    });
  }
}

extension WalkSessionQueryWhereDistinct
    on QueryBuilder<WalkSession, WalkSession, QDistinct> {
  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByAveragePace() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'averagePace');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByCalories() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'calories');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct>
      distinctByDistanceInMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'distanceInMeters');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct>
      distinctByDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'durationInSeconds');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByElevationGain() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'elevationGain');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByElevationLoss() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'elevationLoss');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endTime');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByFormattedDistance(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formattedDistance',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByFormattedDuration(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formattedDuration',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByFormattedPace(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formattedPace',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByMood(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mood', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByPauseTimes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pauseTimes');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByResumeTimes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'resumeTimes');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startTime');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctBySteps() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'steps');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct>
      distinctByTotalPauseDurationInSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalPauseDurationInSeconds');
    });
  }

  QueryBuilder<WalkSession, WalkSession, QDistinct> distinctByTrackingMode(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'trackingMode', caseSensitive: caseSensitive);
    });
  }
}

extension WalkSessionQueryProperty
    on QueryBuilder<WalkSession, WalkSession, QQueryProperty> {
  QueryBuilder<WalkSession, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WalkSession, double, QQueryOperations> averagePaceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'averagePace');
    });
  }

  QueryBuilder<WalkSession, double, QQueryOperations> caloriesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'calories');
    });
  }

  QueryBuilder<WalkSession, double, QQueryOperations>
      distanceInMetersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'distanceInMeters');
    });
  }

  QueryBuilder<WalkSession, int, QQueryOperations> durationInSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'durationInSeconds');
    });
  }

  QueryBuilder<WalkSession, double?, QQueryOperations> elevationGainProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'elevationGain');
    });
  }

  QueryBuilder<WalkSession, double?, QQueryOperations> elevationLossProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'elevationLoss');
    });
  }

  QueryBuilder<WalkSession, DateTime?, QQueryOperations> endTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endTime');
    });
  }

  QueryBuilder<WalkSession, String, QQueryOperations>
      formattedDistanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formattedDistance');
    });
  }

  QueryBuilder<WalkSession, String, QQueryOperations>
      formattedDurationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formattedDuration');
    });
  }

  QueryBuilder<WalkSession, String, QQueryOperations> formattedPaceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formattedPace');
    });
  }

  QueryBuilder<WalkSession, String?, QQueryOperations> moodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mood');
    });
  }

  QueryBuilder<WalkSession, List<DateTime>, QQueryOperations>
      pauseTimesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pauseTimes');
    });
  }

  QueryBuilder<WalkSession, List<DateTime>, QQueryOperations>
      resumeTimesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'resumeTimes');
    });
  }

  QueryBuilder<WalkSession, DateTime, QQueryOperations> startTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startTime');
    });
  }

  QueryBuilder<WalkSession, int, QQueryOperations> stepsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'steps');
    });
  }

  QueryBuilder<WalkSession, int, QQueryOperations>
      totalPauseDurationInSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalPauseDurationInSeconds');
    });
  }

  QueryBuilder<WalkSession, String, QQueryOperations> trackingModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'trackingMode');
    });
  }
}

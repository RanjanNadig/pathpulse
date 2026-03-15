// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGoalsCollection on Isar {
  IsarCollection<Goals> get goals => this.collection();
}

const GoalsSchema = CollectionSchema(
  name: r'Goals',
  id: -8954784304750805117,
  properties: {
    r'dailyCalorieGoal': PropertySchema(
      id: 0,
      name: r'dailyCalorieGoal',
      type: IsarType.long,
    ),
    r'dailyDistanceGoal': PropertySchema(
      id: 1,
      name: r'dailyDistanceGoal',
      type: IsarType.long,
    ),
    r'dailyDistanceInKm': PropertySchema(
      id: 2,
      name: r'dailyDistanceInKm',
      type: IsarType.double,
    ),
    r'dailyStepGoal': PropertySchema(
      id: 3,
      name: r'dailyStepGoal',
      type: IsarType.long,
    ),
    r'weeklyActiveDaysGoal': PropertySchema(
      id: 4,
      name: r'weeklyActiveDaysGoal',
      type: IsarType.long,
    ),
    r'weeklyDistanceGoal': PropertySchema(
      id: 5,
      name: r'weeklyDistanceGoal',
      type: IsarType.long,
    ),
    r'weeklyDistanceInKm': PropertySchema(
      id: 6,
      name: r'weeklyDistanceInKm',
      type: IsarType.double,
    )
  },
  estimateSize: _goalsEstimateSize,
  serialize: _goalsSerialize,
  deserialize: _goalsDeserialize,
  deserializeProp: _goalsDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _goalsGetId,
  getLinks: _goalsGetLinks,
  attach: _goalsAttach,
  version: '3.1.0+1',
);

int _goalsEstimateSize(
  Goals object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _goalsSerialize(
  Goals object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.dailyCalorieGoal);
  writer.writeLong(offsets[1], object.dailyDistanceGoal);
  writer.writeDouble(offsets[2], object.dailyDistanceInKm);
  writer.writeLong(offsets[3], object.dailyStepGoal);
  writer.writeLong(offsets[4], object.weeklyActiveDaysGoal);
  writer.writeLong(offsets[5], object.weeklyDistanceGoal);
  writer.writeDouble(offsets[6], object.weeklyDistanceInKm);
}

Goals _goalsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Goals();
  object.dailyCalorieGoal = reader.readLongOrNull(offsets[0]);
  object.dailyDistanceGoal = reader.readLong(offsets[1]);
  object.dailyStepGoal = reader.readLong(offsets[3]);
  object.id = id;
  object.weeklyActiveDaysGoal = reader.readLong(offsets[4]);
  object.weeklyDistanceGoal = reader.readLong(offsets[5]);
  return object;
}

P _goalsDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _goalsGetId(Goals object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _goalsGetLinks(Goals object) {
  return [];
}

void _goalsAttach(IsarCollection<dynamic> col, Id id, Goals object) {
  object.id = id;
}

extension GoalsQueryWhereSort on QueryBuilder<Goals, Goals, QWhere> {
  QueryBuilder<Goals, Goals, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GoalsQueryWhere on QueryBuilder<Goals, Goals, QWhereClause> {
  QueryBuilder<Goals, Goals, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Goals, Goals, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Goals, Goals, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Goals, Goals, QAfterWhereClause> idBetween(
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

extension GoalsQueryFilter on QueryBuilder<Goals, Goals, QFilterCondition> {
  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyCalorieGoalIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'dailyCalorieGoal',
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      dailyCalorieGoalIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'dailyCalorieGoal',
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyCalorieGoalEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyCalorieGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyCalorieGoalGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyCalorieGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyCalorieGoalLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyCalorieGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyCalorieGoalBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyCalorieGoal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceGoalEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      dailyDistanceGoalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceGoalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceGoalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyDistanceGoal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceInKmEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      dailyDistanceInKmGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceInKmLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyDistanceInKmBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyDistanceInKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyStepGoalEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dailyStepGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyStepGoalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dailyStepGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyStepGoalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dailyStepGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> dailyStepGoalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dailyStepGoal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> idGreaterThan(
    Id value, {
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

  QueryBuilder<Goals, Goals, QAfterFilterCondition> idLessThan(
    Id value, {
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

  QueryBuilder<Goals, Goals, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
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

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyActiveDaysGoalEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weeklyActiveDaysGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      weeklyActiveDaysGoalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weeklyActiveDaysGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      weeklyActiveDaysGoalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weeklyActiveDaysGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyActiveDaysGoalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weeklyActiveDaysGoal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceGoalEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weeklyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      weeklyDistanceGoalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weeklyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceGoalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weeklyDistanceGoal',
        value: value,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceGoalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weeklyDistanceGoal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceInKmEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weeklyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition>
      weeklyDistanceInKmGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weeklyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceInKmLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weeklyDistanceInKm',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Goals, Goals, QAfterFilterCondition> weeklyDistanceInKmBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weeklyDistanceInKm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension GoalsQueryObject on QueryBuilder<Goals, Goals, QFilterCondition> {}

extension GoalsQueryLinks on QueryBuilder<Goals, Goals, QFilterCondition> {}

extension GoalsQuerySortBy on QueryBuilder<Goals, Goals, QSortBy> {
  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyCalorieGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyCalorieGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyCalorieGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyCalorieGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyDistanceGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceInKm', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyDistanceInKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceInKm', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyStepGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyStepGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByDailyStepGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyStepGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyActiveDaysGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyActiveDaysGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyActiveDaysGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyActiveDaysGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyDistanceGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceInKm', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> sortByWeeklyDistanceInKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceInKm', Sort.desc);
    });
  }
}

extension GoalsQuerySortThenBy on QueryBuilder<Goals, Goals, QSortThenBy> {
  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyCalorieGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyCalorieGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyCalorieGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyCalorieGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyDistanceGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceInKm', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyDistanceInKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyDistanceInKm', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyStepGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyStepGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByDailyStepGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyStepGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyActiveDaysGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyActiveDaysGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyActiveDaysGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyActiveDaysGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceGoal', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyDistanceGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceGoal', Sort.desc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceInKm', Sort.asc);
    });
  }

  QueryBuilder<Goals, Goals, QAfterSortBy> thenByWeeklyDistanceInKmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weeklyDistanceInKm', Sort.desc);
    });
  }
}

extension GoalsQueryWhereDistinct on QueryBuilder<Goals, Goals, QDistinct> {
  QueryBuilder<Goals, Goals, QDistinct> distinctByDailyCalorieGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyCalorieGoal');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByDailyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyDistanceGoal');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByDailyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyDistanceInKm');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByDailyStepGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyStepGoal');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByWeeklyActiveDaysGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weeklyActiveDaysGoal');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByWeeklyDistanceGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weeklyDistanceGoal');
    });
  }

  QueryBuilder<Goals, Goals, QDistinct> distinctByWeeklyDistanceInKm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weeklyDistanceInKm');
    });
  }
}

extension GoalsQueryProperty on QueryBuilder<Goals, Goals, QQueryProperty> {
  QueryBuilder<Goals, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Goals, int?, QQueryOperations> dailyCalorieGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyCalorieGoal');
    });
  }

  QueryBuilder<Goals, int, QQueryOperations> dailyDistanceGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyDistanceGoal');
    });
  }

  QueryBuilder<Goals, double, QQueryOperations> dailyDistanceInKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyDistanceInKm');
    });
  }

  QueryBuilder<Goals, int, QQueryOperations> dailyStepGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyStepGoal');
    });
  }

  QueryBuilder<Goals, int, QQueryOperations> weeklyActiveDaysGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weeklyActiveDaysGoal');
    });
  }

  QueryBuilder<Goals, int, QQueryOperations> weeklyDistanceGoalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weeklyDistanceGoal');
    });
  }

  QueryBuilder<Goals, double, QQueryOperations> weeklyDistanceInKmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weeklyDistanceInKm');
    });
  }
}

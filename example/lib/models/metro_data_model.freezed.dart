// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'metro_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MetroDataModel {

@JsonKey(name: 'city') String? get city;@JsonKey(name: 'metroLines') List<MetroLines>? get metroLines;
/// Create a copy of MetroDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetroDataModelCopyWith<MetroDataModel> get copyWith => _$MetroDataModelCopyWithImpl<MetroDataModel>(this as MetroDataModel, _$identity);

  /// Serializes this MetroDataModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetroDataModel&&(identical(other.city, city) || other.city == city)&&const DeepCollectionEquality().equals(other.metroLines, metroLines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,const DeepCollectionEquality().hash(metroLines));

@override
String toString() {
  return 'MetroDataModel(city: $city, metroLines: $metroLines)';
}


}

/// @nodoc
abstract mixin class $MetroDataModelCopyWith<$Res>  {
  factory $MetroDataModelCopyWith(MetroDataModel value, $Res Function(MetroDataModel) _then) = _$MetroDataModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'city') String? city,@JsonKey(name: 'metroLines') List<MetroLines>? metroLines
});




}
/// @nodoc
class _$MetroDataModelCopyWithImpl<$Res>
    implements $MetroDataModelCopyWith<$Res> {
  _$MetroDataModelCopyWithImpl(this._self, this._then);

  final MetroDataModel _self;
  final $Res Function(MetroDataModel) _then;

/// Create a copy of MetroDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = freezed,Object? metroLines = freezed,}) {
  return _then(_self.copyWith(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,metroLines: freezed == metroLines ? _self.metroLines : metroLines // ignore: cast_nullable_to_non_nullable
as List<MetroLines>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetroDataModel].
extension MetroDataModelPatterns on MetroDataModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetroDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetroDataModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetroDataModel value)  $default,){
final _that = this;
switch (_that) {
case _MetroDataModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetroDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _MetroDataModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'city')  String? city, @JsonKey(name: 'metroLines')  List<MetroLines>? metroLines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetroDataModel() when $default != null:
return $default(_that.city,_that.metroLines);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'city')  String? city, @JsonKey(name: 'metroLines')  List<MetroLines>? metroLines)  $default,) {final _that = this;
switch (_that) {
case _MetroDataModel():
return $default(_that.city,_that.metroLines);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'city')  String? city, @JsonKey(name: 'metroLines')  List<MetroLines>? metroLines)?  $default,) {final _that = this;
switch (_that) {
case _MetroDataModel() when $default != null:
return $default(_that.city,_that.metroLines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetroDataModel implements MetroDataModel {
  const _MetroDataModel({@JsonKey(name: 'city') this.city, @JsonKey(name: 'metroLines') final  List<MetroLines>? metroLines}): _metroLines = metroLines;
  factory _MetroDataModel.fromJson(Map<String, dynamic> json) => _$MetroDataModelFromJson(json);

@override@JsonKey(name: 'city') final  String? city;
 final  List<MetroLines>? _metroLines;
@override@JsonKey(name: 'metroLines') List<MetroLines>? get metroLines {
  final value = _metroLines;
  if (value == null) return null;
  if (_metroLines is EqualUnmodifiableListView) return _metroLines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MetroDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetroDataModelCopyWith<_MetroDataModel> get copyWith => __$MetroDataModelCopyWithImpl<_MetroDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetroDataModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetroDataModel&&(identical(other.city, city) || other.city == city)&&const DeepCollectionEquality().equals(other._metroLines, _metroLines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,const DeepCollectionEquality().hash(_metroLines));

@override
String toString() {
  return 'MetroDataModel(city: $city, metroLines: $metroLines)';
}


}

/// @nodoc
abstract mixin class _$MetroDataModelCopyWith<$Res> implements $MetroDataModelCopyWith<$Res> {
  factory _$MetroDataModelCopyWith(_MetroDataModel value, $Res Function(_MetroDataModel) _then) = __$MetroDataModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'city') String? city,@JsonKey(name: 'metroLines') List<MetroLines>? metroLines
});




}
/// @nodoc
class __$MetroDataModelCopyWithImpl<$Res>
    implements _$MetroDataModelCopyWith<$Res> {
  __$MetroDataModelCopyWithImpl(this._self, this._then);

  final _MetroDataModel _self;
  final $Res Function(_MetroDataModel) _then;

/// Create a copy of MetroDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? metroLines = freezed,}) {
  return _then(_MetroDataModel(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,metroLines: freezed == metroLines ? _self._metroLines : metroLines // ignore: cast_nullable_to_non_nullable
as List<MetroLines>?,
  ));
}


}


/// @nodoc
mixin _$MetroLines {

@JsonKey(name: 'name') String? get name;@JsonKey(name: 'whatsappNumber') String? get whatsappNumber;@JsonKey(name: 'route') String? get route;@JsonKey(name: 'line') String? get line;@JsonKey(name: 'color') String? get color;
/// Create a copy of MetroLines
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetroLinesCopyWith<MetroLines> get copyWith => _$MetroLinesCopyWithImpl<MetroLines>(this as MetroLines, _$identity);

  /// Serializes this MetroLines to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetroLines&&(identical(other.name, name) || other.name == name)&&(identical(other.whatsappNumber, whatsappNumber) || other.whatsappNumber == whatsappNumber)&&(identical(other.route, route) || other.route == route)&&(identical(other.line, line) || other.line == line)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,whatsappNumber,route,line,color);

@override
String toString() {
  return 'MetroLines(name: $name, whatsappNumber: $whatsappNumber, route: $route, line: $line, color: $color)';
}


}

/// @nodoc
abstract mixin class $MetroLinesCopyWith<$Res>  {
  factory $MetroLinesCopyWith(MetroLines value, $Res Function(MetroLines) _then) = _$MetroLinesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String? name,@JsonKey(name: 'whatsappNumber') String? whatsappNumber,@JsonKey(name: 'route') String? route,@JsonKey(name: 'line') String? line,@JsonKey(name: 'color') String? color
});




}
/// @nodoc
class _$MetroLinesCopyWithImpl<$Res>
    implements $MetroLinesCopyWith<$Res> {
  _$MetroLinesCopyWithImpl(this._self, this._then);

  final MetroLines _self;
  final $Res Function(MetroLines) _then;

/// Create a copy of MetroLines
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? whatsappNumber = freezed,Object? route = freezed,Object? line = freezed,Object? color = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,whatsappNumber: freezed == whatsappNumber ? _self.whatsappNumber : whatsappNumber // ignore: cast_nullable_to_non_nullable
as String?,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MetroLines].
extension MetroLinesPatterns on MetroLines {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetroLines value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetroLines() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetroLines value)  $default,){
final _that = this;
switch (_that) {
case _MetroLines():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetroLines value)?  $default,){
final _that = this;
switch (_that) {
case _MetroLines() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'whatsappNumber')  String? whatsappNumber, @JsonKey(name: 'route')  String? route, @JsonKey(name: 'line')  String? line, @JsonKey(name: 'color')  String? color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetroLines() when $default != null:
return $default(_that.name,_that.whatsappNumber,_that.route,_that.line,_that.color);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'whatsappNumber')  String? whatsappNumber, @JsonKey(name: 'route')  String? route, @JsonKey(name: 'line')  String? line, @JsonKey(name: 'color')  String? color)  $default,) {final _that = this;
switch (_that) {
case _MetroLines():
return $default(_that.name,_that.whatsappNumber,_that.route,_that.line,_that.color);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String? name, @JsonKey(name: 'whatsappNumber')  String? whatsappNumber, @JsonKey(name: 'route')  String? route, @JsonKey(name: 'line')  String? line, @JsonKey(name: 'color')  String? color)?  $default,) {final _that = this;
switch (_that) {
case _MetroLines() when $default != null:
return $default(_that.name,_that.whatsappNumber,_that.route,_that.line,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MetroLines implements MetroLines {
  const _MetroLines({@JsonKey(name: 'name') this.name, @JsonKey(name: 'whatsappNumber') this.whatsappNumber, @JsonKey(name: 'route') this.route, @JsonKey(name: 'line') this.line, @JsonKey(name: 'color') this.color});
  factory _MetroLines.fromJson(Map<String, dynamic> json) => _$MetroLinesFromJson(json);

@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'whatsappNumber') final  String? whatsappNumber;
@override@JsonKey(name: 'route') final  String? route;
@override@JsonKey(name: 'line') final  String? line;
@override@JsonKey(name: 'color') final  String? color;

/// Create a copy of MetroLines
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetroLinesCopyWith<_MetroLines> get copyWith => __$MetroLinesCopyWithImpl<_MetroLines>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MetroLinesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetroLines&&(identical(other.name, name) || other.name == name)&&(identical(other.whatsappNumber, whatsappNumber) || other.whatsappNumber == whatsappNumber)&&(identical(other.route, route) || other.route == route)&&(identical(other.line, line) || other.line == line)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,whatsappNumber,route,line,color);

@override
String toString() {
  return 'MetroLines(name: $name, whatsappNumber: $whatsappNumber, route: $route, line: $line, color: $color)';
}


}

/// @nodoc
abstract mixin class _$MetroLinesCopyWith<$Res> implements $MetroLinesCopyWith<$Res> {
  factory _$MetroLinesCopyWith(_MetroLines value, $Res Function(_MetroLines) _then) = __$MetroLinesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String? name,@JsonKey(name: 'whatsappNumber') String? whatsappNumber,@JsonKey(name: 'route') String? route,@JsonKey(name: 'line') String? line,@JsonKey(name: 'color') String? color
});




}
/// @nodoc
class __$MetroLinesCopyWithImpl<$Res>
    implements _$MetroLinesCopyWith<$Res> {
  __$MetroLinesCopyWithImpl(this._self, this._then);

  final _MetroLines _self;
  final $Res Function(_MetroLines) _then;

/// Create a copy of MetroLines
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? whatsappNumber = freezed,Object? route = freezed,Object? line = freezed,Object? color = freezed,}) {
  return _then(_MetroLines(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,whatsappNumber: freezed == whatsappNumber ? _self.whatsappNumber : whatsappNumber // ignore: cast_nullable_to_non_nullable
as String?,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

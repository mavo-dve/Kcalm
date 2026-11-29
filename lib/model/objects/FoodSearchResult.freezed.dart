// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'FoodSearchResult.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodSearchResult {

 String get codiceBarre; String get nome; String? get marca;
/// Create a copy of FoodSearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodSearchResultCopyWith<FoodSearchResult> get copyWith => _$FoodSearchResultCopyWithImpl<FoodSearchResult>(this as FoodSearchResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FoodSearchResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodSearchResult&&(identical(other.codiceBarre, _this.codiceBarre) || other.codiceBarre == _this.codiceBarre)&&(identical(other.nome, _this.nome) || other.nome == _this.nome)&&(identical(other.marca, _this.marca) || other.marca == _this.marca));
}


@override
int get hashCode {
  final _this = this as FoodSearchResult;
  return Object.hash(runtimeType,_this.codiceBarre,_this.nome,_this.marca);
}

@override
String toString() {
  final _this = this as FoodSearchResult;
  return 'FoodSearchResult(codiceBarre: ${_this.codiceBarre}, nome: ${_this.nome}, marca: ${_this.marca})';
}


}

/// @nodoc
abstract mixin class $FoodSearchResultCopyWith<$Res>  {
  factory $FoodSearchResultCopyWith(FoodSearchResult value, $Res Function(FoodSearchResult) _then) = _$FoodSearchResultCopyWithImpl;
@useResult
$Res call({
 String codiceBarre, String nome, String? marca
});




}
/// @nodoc
class _$FoodSearchResultCopyWithImpl<$Res>
    implements $FoodSearchResultCopyWith<$Res> {
  _$FoodSearchResultCopyWithImpl(this._self, this._then);

  final FoodSearchResult _self;
  final $Res Function(FoodSearchResult) _then;

/// Create a copy of FoodSearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? codiceBarre = null,Object? nome = null,Object? marca = freezed,}) {
  return _then(FoodSearchResult(
codiceBarre: null == codiceBarre ? _self.codiceBarre : codiceBarre // ignore: cast_nullable_to_non_nullable
as String,nome: null == nome ? _self.nome : nome // ignore: cast_nullable_to_non_nullable
as String,marca: freezed == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodSearchResult].
extension FoodSearchResultPatterns on FoodSearchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodSearchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodSearchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodSearchResult value)  $default,){
final _that = this;
switch (_that) {
case _FoodSearchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodSearchResult value)?  $default,){
final _that = this;
switch (_that) {
case _FoodSearchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String codiceBarre,  String nome,  String? marca)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodSearchResult() when $default != null:
return $default(_that.codiceBarre,_that.nome,_that.marca);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String codiceBarre,  String nome,  String? marca)  $default,) {final _that = this;
switch (_that) {
case _FoodSearchResult():
return $default(_that.codiceBarre,_that.nome,_that.marca);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String codiceBarre,  String nome,  String? marca)?  $default,) {final _that = this;
switch (_that) {
case _FoodSearchResult() when $default != null:
return $default(_that.codiceBarre,_that.nome,_that.marca);case _:
  return null;

}
}

}

/// @nodoc


class _FoodSearchResult implements FoodSearchResult {
  const _FoodSearchResult({required this.codiceBarre, required this.nome, this.marca});
  

@override final  String codiceBarre;
@override final  String nome;
@override final  String? marca;

/// Create a copy of FoodSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodSearchResultCopyWith<_FoodSearchResult> get copyWith => __$FoodSearchResultCopyWithImpl<_FoodSearchResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodSearchResult&&(identical(other.codiceBarre, codiceBarre) || other.codiceBarre == codiceBarre)&&(identical(other.nome, nome) || other.nome == nome)&&(identical(other.marca, marca) || other.marca == marca));
}


@override
int get hashCode {
    return Object.hash(runtimeType,codiceBarre,nome,marca);
}

@override
String toString() {
    return 'FoodSearchResult(codiceBarre: $codiceBarre, nome: $nome, marca: $marca)';
}


}

/// @nodoc
abstract mixin class _$FoodSearchResultCopyWith<$Res> implements $FoodSearchResultCopyWith<$Res> {
  factory _$FoodSearchResultCopyWith(_FoodSearchResult value, $Res Function(_FoodSearchResult) _then) = __$FoodSearchResultCopyWithImpl;
@override @useResult
$Res call({
 String codiceBarre, String nome, String? marca
});




}
/// @nodoc
class __$FoodSearchResultCopyWithImpl<$Res>
    implements _$FoodSearchResultCopyWith<$Res> {
  __$FoodSearchResultCopyWithImpl(this._self, this._then);

  final _FoodSearchResult _self;
  final $Res Function(_FoodSearchResult) _then;

/// Create a copy of FoodSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? codiceBarre = null,Object? nome = null,Object? marca = freezed,}) {
  return _then(_FoodSearchResult(
codiceBarre: null == codiceBarre ? _self.codiceBarre : codiceBarre // ignore: cast_nullable_to_non_nullable
as String,nome: null == nome ? _self.nome : nome // ignore: cast_nullable_to_non_nullable
as String,marca: freezed == marca ? _self.marca : marca // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

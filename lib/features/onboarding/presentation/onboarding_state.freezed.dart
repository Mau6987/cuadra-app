// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpenseDraft {

/// `template_key` of its category; [CategoryKeys.otherExpense] for the
/// ones the user adds.
 String get categoryKey;/// Stable id for the row, so its field keeps its text.
 String get id;/// What the user wrote as its name; empty for the examples, which use
/// their category's name.
 String get name; String get amountText; bool get checked;/// Already saved: a retry does not create it twice (RF-11).
 bool get saved;/// How often it repeats and when it is due first (BUG-032), so it is
/// reminded. Null is today, shown as such and changeable.
 RecurringFrequency get frequency; DateTime? get dueOn;
/// Create a copy of ExpenseDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseDraftCopyWith<ExpenseDraft> get copyWith => _$ExpenseDraftCopyWithImpl<ExpenseDraft>(this as ExpenseDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExpenseDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseDraft&&(identical(other.categoryKey, _this.categoryKey) || other.categoryKey == _this.categoryKey)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.amountText, _this.amountText) || other.amountText == _this.amountText)&&(identical(other.checked, _this.checked) || other.checked == _this.checked)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.dueOn, _this.dueOn) || other.dueOn == _this.dueOn));
}


@override
int get hashCode {
  final _this = this as ExpenseDraft;
  return Object.hash(runtimeType,_this.categoryKey,_this.id,_this.name,_this.amountText,_this.checked,_this.saved,_this.frequency,_this.dueOn);
}

@override
String toString() {
  final _this = this as ExpenseDraft;
  return 'ExpenseDraft(categoryKey: ${_this.categoryKey}, id: ${_this.id}, name: ${_this.name}, amountText: ${_this.amountText}, checked: ${_this.checked}, saved: ${_this.saved}, frequency: ${_this.frequency}, dueOn: ${_this.dueOn})';
}


}

/// @nodoc
abstract mixin class $ExpenseDraftCopyWith<$Res>  {
  factory $ExpenseDraftCopyWith(ExpenseDraft value, $Res Function(ExpenseDraft) _then) = _$ExpenseDraftCopyWithImpl;
@useResult
$Res call({
 String categoryKey, String id, String name, String amountText, bool checked, bool saved, RecurringFrequency frequency, DateTime? dueOn
});




}
/// @nodoc
class _$ExpenseDraftCopyWithImpl<$Res>
    implements $ExpenseDraftCopyWith<$Res> {
  _$ExpenseDraftCopyWithImpl(this._self, this._then);

  final ExpenseDraft _self;
  final $Res Function(ExpenseDraft) _then;

/// Create a copy of ExpenseDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categoryKey = null,Object? id = null,Object? name = null,Object? amountText = null,Object? checked = null,Object? saved = null,Object? frequency = null,Object? dueOn = freezed,}) {
  return _then(ExpenseDraft(
categoryKey: null == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as RecurringFrequency,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseDraft].
extension ExpenseDraftPatterns on ExpenseDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseDraft value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String categoryKey,  String id,  String name,  String amountText,  bool checked,  bool saved,  RecurringFrequency frequency,  DateTime? dueOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseDraft() when $default != null:
return $default(_that.categoryKey,_that.id,_that.name,_that.amountText,_that.checked,_that.saved,_that.frequency,_that.dueOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String categoryKey,  String id,  String name,  String amountText,  bool checked,  bool saved,  RecurringFrequency frequency,  DateTime? dueOn)  $default,) {final _that = this;
switch (_that) {
case _ExpenseDraft():
return $default(_that.categoryKey,_that.id,_that.name,_that.amountText,_that.checked,_that.saved,_that.frequency,_that.dueOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String categoryKey,  String id,  String name,  String amountText,  bool checked,  bool saved,  RecurringFrequency frequency,  DateTime? dueOn)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseDraft() when $default != null:
return $default(_that.categoryKey,_that.id,_that.name,_that.amountText,_that.checked,_that.saved,_that.frequency,_that.dueOn);case _:
  return null;

}
}

}

/// @nodoc


class _ExpenseDraft implements ExpenseDraft {
  const _ExpenseDraft({required this.categoryKey, required this.id, this.name = '', this.amountText = '', this.checked = true, this.saved = false, this.frequency = RecurringFrequency.monthly, this.dueOn});
  

/// `template_key` of its category; [CategoryKeys.otherExpense] for the
/// ones the user adds.
@override final  String categoryKey;
/// Stable id for the row, so its field keeps its text.
@override final  String id;
/// What the user wrote as its name; empty for the examples, which use
/// their category's name.
@override@JsonKey() final  String name;
@override@JsonKey() final  String amountText;
@override@JsonKey() final  bool checked;
/// Already saved: a retry does not create it twice (RF-11).
@override@JsonKey() final  bool saved;
/// How often it repeats and when it is due first (BUG-032), so it is
/// reminded. Null is today, shown as such and changeable.
@override@JsonKey() final  RecurringFrequency frequency;
@override final  DateTime? dueOn;

/// Create a copy of ExpenseDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseDraftCopyWith<_ExpenseDraft> get copyWith => __$ExpenseDraftCopyWithImpl<_ExpenseDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseDraft&&(identical(other.categoryKey, categoryKey) || other.categoryKey == categoryKey)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.checked, checked) || other.checked == checked)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.dueOn, dueOn) || other.dueOn == dueOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryKey,id,name,amountText,checked,saved,frequency,dueOn);
}

@override
String toString() {
    return 'ExpenseDraft(categoryKey: $categoryKey, id: $id, name: $name, amountText: $amountText, checked: $checked, saved: $saved, frequency: $frequency, dueOn: $dueOn)';
}


}

/// @nodoc
abstract mixin class _$ExpenseDraftCopyWith<$Res> implements $ExpenseDraftCopyWith<$Res> {
  factory _$ExpenseDraftCopyWith(_ExpenseDraft value, $Res Function(_ExpenseDraft) _then) = __$ExpenseDraftCopyWithImpl;
@override @useResult
$Res call({
 String categoryKey, String id, String name, String amountText, bool checked, bool saved, RecurringFrequency frequency, DateTime? dueOn
});




}
/// @nodoc
class __$ExpenseDraftCopyWithImpl<$Res>
    implements _$ExpenseDraftCopyWith<$Res> {
  __$ExpenseDraftCopyWithImpl(this._self, this._then);

  final _ExpenseDraft _self;
  final $Res Function(_ExpenseDraft) _then;

/// Create a copy of ExpenseDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categoryKey = null,Object? id = null,Object? name = null,Object? amountText = null,Object? checked = null,Object? saved = null,Object? frequency = null,Object? dueOn = freezed,}) {
  return _then(_ExpenseDraft(
categoryKey: null == categoryKey ? _self.categoryKey : categoryKey // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,checked: null == checked ? _self.checked : checked // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as RecurringFrequency,dueOn: freezed == dueOn ? _self.dueOn : dueOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$OnboardingState {

 bool get loading; bool get saving;/// API error `code` of the last failed step, if any.
 String? get errorCode; List<Country> get countries; List<CurrencyOption> get currencies; List<Institution> get institutions; List<Category> get categories; String? get countryCode; String? get currencyCode;/// The main currency the API already has (RF-11: not saved twice).
 String? get savedCurrency; String get cashText; String? get institutionCode; bool get customCard; String get customCardName; String get last4; String get cardBalanceText; bool get cashSaved; bool get cardSaved;/// The accounts already created and the opening balance they were saved
/// with: going back, a new amount corrects them (BUG-036).
 String? get cashAccountId; String? get cardAccountId; String? get savedCash; String? get savedCardBalance;/// The card filled on "Tu tarjeta", not sent yet: "Continuar" on "¿Dónde
/// está tu dinero?" saves it after the cash, so the cash stays editable.
 bool get cardReady; PeriodType get periodType; String get incomeText; String get incomeCategoryKey; bool get incomeSaved; List<ExpenseDraft> get expenses; OnboardingSummary? get summary;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&const DeepCollectionEquality().equals(other.currencies, _this.currencies)&&const DeepCollectionEquality().equals(other.institutions, _this.institutions)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.currencyCode, _this.currencyCode) || other.currencyCode == _this.currencyCode)&&(identical(other.savedCurrency, _this.savedCurrency) || other.savedCurrency == _this.savedCurrency)&&(identical(other.cashText, _this.cashText) || other.cashText == _this.cashText)&&(identical(other.institutionCode, _this.institutionCode) || other.institutionCode == _this.institutionCode)&&(identical(other.customCard, _this.customCard) || other.customCard == _this.customCard)&&(identical(other.customCardName, _this.customCardName) || other.customCardName == _this.customCardName)&&(identical(other.last4, _this.last4) || other.last4 == _this.last4)&&(identical(other.cardBalanceText, _this.cardBalanceText) || other.cardBalanceText == _this.cardBalanceText)&&(identical(other.cashSaved, _this.cashSaved) || other.cashSaved == _this.cashSaved)&&(identical(other.cardSaved, _this.cardSaved) || other.cardSaved == _this.cardSaved)&&(identical(other.cashAccountId, _this.cashAccountId) || other.cashAccountId == _this.cashAccountId)&&(identical(other.cardAccountId, _this.cardAccountId) || other.cardAccountId == _this.cardAccountId)&&(identical(other.savedCash, _this.savedCash) || other.savedCash == _this.savedCash)&&(identical(other.savedCardBalance, _this.savedCardBalance) || other.savedCardBalance == _this.savedCardBalance)&&(identical(other.cardReady, _this.cardReady) || other.cardReady == _this.cardReady)&&(identical(other.periodType, _this.periodType) || other.periodType == _this.periodType)&&(identical(other.incomeText, _this.incomeText) || other.incomeText == _this.incomeText)&&(identical(other.incomeCategoryKey, _this.incomeCategoryKey) || other.incomeCategoryKey == _this.incomeCategoryKey)&&(identical(other.incomeSaved, _this.incomeSaved) || other.incomeSaved == _this.incomeSaved)&&const DeepCollectionEquality().equals(other.expenses, _this.expenses)&&(identical(other.summary, _this.summary) || other.summary == _this.summary));
}


@override
int get hashCode {
  final _this = this as OnboardingState;
  return Object.hashAll([runtimeType,_this.loading,_this.saving,_this.errorCode,const DeepCollectionEquality().hash(_this.countries),const DeepCollectionEquality().hash(_this.currencies),const DeepCollectionEquality().hash(_this.institutions),const DeepCollectionEquality().hash(_this.categories),_this.countryCode,_this.currencyCode,_this.savedCurrency,_this.cashText,_this.institutionCode,_this.customCard,_this.customCardName,_this.last4,_this.cardBalanceText,_this.cashSaved,_this.cardSaved,_this.cashAccountId,_this.cardAccountId,_this.savedCash,_this.savedCardBalance,_this.cardReady,_this.periodType,_this.incomeText,_this.incomeCategoryKey,_this.incomeSaved,const DeepCollectionEquality().hash(_this.expenses),_this.summary]);
}

@override
String toString() {
  final _this = this as OnboardingState;
  return 'OnboardingState(loading: ${_this.loading}, saving: ${_this.saving}, errorCode: ${_this.errorCode}, countries: ${_this.countries}, currencies: ${_this.currencies}, institutions: ${_this.institutions}, categories: ${_this.categories}, countryCode: ${_this.countryCode}, currencyCode: ${_this.currencyCode}, savedCurrency: ${_this.savedCurrency}, cashText: ${_this.cashText}, institutionCode: ${_this.institutionCode}, customCard: ${_this.customCard}, customCardName: ${_this.customCardName}, last4: ${_this.last4}, cardBalanceText: ${_this.cardBalanceText}, cashSaved: ${_this.cashSaved}, cardSaved: ${_this.cardSaved}, cashAccountId: ${_this.cashAccountId}, cardAccountId: ${_this.cardAccountId}, savedCash: ${_this.savedCash}, savedCardBalance: ${_this.savedCardBalance}, cardReady: ${_this.cardReady}, periodType: ${_this.periodType}, incomeText: ${_this.incomeText}, incomeCategoryKey: ${_this.incomeCategoryKey}, incomeSaved: ${_this.incomeSaved}, expenses: ${_this.expenses}, summary: ${_this.summary})';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 bool loading, bool saving, String? errorCode, List<Country> countries, List<CurrencyOption> currencies, List<Institution> institutions, List<Category> categories, String? countryCode, String? currencyCode, String? savedCurrency, String cashText, String? institutionCode, bool customCard, String customCardName, String last4, String cardBalanceText, bool cashSaved, bool cardSaved, String? cashAccountId, String? cardAccountId, String? savedCash, String? savedCardBalance, bool cardReady, PeriodType periodType, String incomeText, String incomeCategoryKey, bool incomeSaved, List<ExpenseDraft> expenses, OnboardingSummary? summary
});




}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? saving = null,Object? errorCode = freezed,Object? countries = null,Object? currencies = null,Object? institutions = null,Object? categories = null,Object? countryCode = freezed,Object? currencyCode = freezed,Object? savedCurrency = freezed,Object? cashText = null,Object? institutionCode = freezed,Object? customCard = null,Object? customCardName = null,Object? last4 = null,Object? cardBalanceText = null,Object? cashSaved = null,Object? cardSaved = null,Object? cashAccountId = freezed,Object? cardAccountId = freezed,Object? savedCash = freezed,Object? savedCardBalance = freezed,Object? cardReady = null,Object? periodType = null,Object? incomeText = null,Object? incomeCategoryKey = null,Object? incomeSaved = null,Object? expenses = null,Object? summary = freezed,}) {
  return _then(OnboardingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<Country>,currencies: null == currencies ? _self.currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<CurrencyOption>,institutions: null == institutions ? _self.institutions : institutions // ignore: cast_nullable_to_non_nullable
as List<Institution>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,savedCurrency: freezed == savedCurrency ? _self.savedCurrency : savedCurrency // ignore: cast_nullable_to_non_nullable
as String?,cashText: null == cashText ? _self.cashText : cashText // ignore: cast_nullable_to_non_nullable
as String,institutionCode: freezed == institutionCode ? _self.institutionCode : institutionCode // ignore: cast_nullable_to_non_nullable
as String?,customCard: null == customCard ? _self.customCard : customCard // ignore: cast_nullable_to_non_nullable
as bool,customCardName: null == customCardName ? _self.customCardName : customCardName // ignore: cast_nullable_to_non_nullable
as String,last4: null == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String,cardBalanceText: null == cardBalanceText ? _self.cardBalanceText : cardBalanceText // ignore: cast_nullable_to_non_nullable
as String,cashSaved: null == cashSaved ? _self.cashSaved : cashSaved // ignore: cast_nullable_to_non_nullable
as bool,cardSaved: null == cardSaved ? _self.cardSaved : cardSaved // ignore: cast_nullable_to_non_nullable
as bool,cashAccountId: freezed == cashAccountId ? _self.cashAccountId : cashAccountId // ignore: cast_nullable_to_non_nullable
as String?,cardAccountId: freezed == cardAccountId ? _self.cardAccountId : cardAccountId // ignore: cast_nullable_to_non_nullable
as String?,savedCash: freezed == savedCash ? _self.savedCash : savedCash // ignore: cast_nullable_to_non_nullable
as String?,savedCardBalance: freezed == savedCardBalance ? _self.savedCardBalance : savedCardBalance // ignore: cast_nullable_to_non_nullable
as String?,cardReady: null == cardReady ? _self.cardReady : cardReady // ignore: cast_nullable_to_non_nullable
as bool,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as PeriodType,incomeText: null == incomeText ? _self.incomeText : incomeText // ignore: cast_nullable_to_non_nullable
as String,incomeCategoryKey: null == incomeCategoryKey ? _self.incomeCategoryKey : incomeCategoryKey // ignore: cast_nullable_to_non_nullable
as String,incomeSaved: null == incomeSaved ? _self.incomeSaved : incomeSaved // ignore: cast_nullable_to_non_nullable
as bool,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<ExpenseDraft>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OnboardingSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  bool saving,  String? errorCode,  List<Country> countries,  List<CurrencyOption> currencies,  List<Institution> institutions,  List<Category> categories,  String? countryCode,  String? currencyCode,  String? savedCurrency,  String cashText,  String? institutionCode,  bool customCard,  String customCardName,  String last4,  String cardBalanceText,  bool cashSaved,  bool cardSaved,  String? cashAccountId,  String? cardAccountId,  String? savedCash,  String? savedCardBalance,  bool cardReady,  PeriodType periodType,  String incomeText,  String incomeCategoryKey,  bool incomeSaved,  List<ExpenseDraft> expenses,  OnboardingSummary? summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.loading,_that.saving,_that.errorCode,_that.countries,_that.currencies,_that.institutions,_that.categories,_that.countryCode,_that.currencyCode,_that.savedCurrency,_that.cashText,_that.institutionCode,_that.customCard,_that.customCardName,_that.last4,_that.cardBalanceText,_that.cashSaved,_that.cardSaved,_that.cashAccountId,_that.cardAccountId,_that.savedCash,_that.savedCardBalance,_that.cardReady,_that.periodType,_that.incomeText,_that.incomeCategoryKey,_that.incomeSaved,_that.expenses,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  bool saving,  String? errorCode,  List<Country> countries,  List<CurrencyOption> currencies,  List<Institution> institutions,  List<Category> categories,  String? countryCode,  String? currencyCode,  String? savedCurrency,  String cashText,  String? institutionCode,  bool customCard,  String customCardName,  String last4,  String cardBalanceText,  bool cashSaved,  bool cardSaved,  String? cashAccountId,  String? cardAccountId,  String? savedCash,  String? savedCardBalance,  bool cardReady,  PeriodType periodType,  String incomeText,  String incomeCategoryKey,  bool incomeSaved,  List<ExpenseDraft> expenses,  OnboardingSummary? summary)  $default,) {final _that = this;
switch (_that) {
case _OnboardingState():
return $default(_that.loading,_that.saving,_that.errorCode,_that.countries,_that.currencies,_that.institutions,_that.categories,_that.countryCode,_that.currencyCode,_that.savedCurrency,_that.cashText,_that.institutionCode,_that.customCard,_that.customCardName,_that.last4,_that.cardBalanceText,_that.cashSaved,_that.cardSaved,_that.cashAccountId,_that.cardAccountId,_that.savedCash,_that.savedCardBalance,_that.cardReady,_that.periodType,_that.incomeText,_that.incomeCategoryKey,_that.incomeSaved,_that.expenses,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  bool saving,  String? errorCode,  List<Country> countries,  List<CurrencyOption> currencies,  List<Institution> institutions,  List<Category> categories,  String? countryCode,  String? currencyCode,  String? savedCurrency,  String cashText,  String? institutionCode,  bool customCard,  String customCardName,  String last4,  String cardBalanceText,  bool cashSaved,  bool cardSaved,  String? cashAccountId,  String? cardAccountId,  String? savedCash,  String? savedCardBalance,  bool cardReady,  PeriodType periodType,  String incomeText,  String incomeCategoryKey,  bool incomeSaved,  List<ExpenseDraft> expenses,  OnboardingSummary? summary)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.loading,_that.saving,_that.errorCode,_that.countries,_that.currencies,_that.institutions,_that.categories,_that.countryCode,_that.currencyCode,_that.savedCurrency,_that.cashText,_that.institutionCode,_that.customCard,_that.customCardName,_that.last4,_that.cardBalanceText,_that.cashSaved,_that.cardSaved,_that.cashAccountId,_that.cardAccountId,_that.savedCash,_that.savedCardBalance,_that.cardReady,_that.periodType,_that.incomeText,_that.incomeCategoryKey,_that.incomeSaved,_that.expenses,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingState extends OnboardingState {
  const _OnboardingState({this.loading = false, this.saving = false, this.errorCode,  List<Country> countries = const [],  List<CurrencyOption> currencies = const [],  List<Institution> institutions = const [],  List<Category> categories = const [], this.countryCode, this.currencyCode, this.savedCurrency, this.cashText = '', this.institutionCode, this.customCard = false, this.customCardName = '', this.last4 = '', this.cardBalanceText = '', this.cashSaved = false, this.cardSaved = false, this.cashAccountId, this.cardAccountId, this.savedCash, this.savedCardBalance, this.cardReady = false, this.periodType = PeriodType.monthly, this.incomeText = '', this.incomeCategoryKey = CategoryKeys.salary, this.incomeSaved = false,  List<ExpenseDraft> expenses = const [], this.summary}): _countries = countries,_currencies = currencies,_institutions = institutions,_categories = categories,_expenses = expenses,super._();
  

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool saving;
/// API error `code` of the last failed step, if any.
@override final  String? errorCode;
 final  List<Country> _countries;
@override@JsonKey() List<Country> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}

 final  List<CurrencyOption> _currencies;
@override@JsonKey() List<CurrencyOption> get currencies {
  if (_currencies is EqualUnmodifiableListView) return _currencies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currencies);
}

 final  List<Institution> _institutions;
@override@JsonKey() List<Institution> get institutions {
  if (_institutions is EqualUnmodifiableListView) return _institutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_institutions);
}

 final  List<Category> _categories;
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? countryCode;
@override final  String? currencyCode;
/// The main currency the API already has (RF-11: not saved twice).
@override final  String? savedCurrency;
@override@JsonKey() final  String cashText;
@override final  String? institutionCode;
@override@JsonKey() final  bool customCard;
@override@JsonKey() final  String customCardName;
@override@JsonKey() final  String last4;
@override@JsonKey() final  String cardBalanceText;
@override@JsonKey() final  bool cashSaved;
@override@JsonKey() final  bool cardSaved;
/// The accounts already created and the opening balance they were saved
/// with: going back, a new amount corrects them (BUG-036).
@override final  String? cashAccountId;
@override final  String? cardAccountId;
@override final  String? savedCash;
@override final  String? savedCardBalance;
/// The card filled on "Tu tarjeta", not sent yet: "Continuar" on "¿Dónde
/// está tu dinero?" saves it after the cash, so the cash stays editable.
@override@JsonKey() final  bool cardReady;
@override@JsonKey() final  PeriodType periodType;
@override@JsonKey() final  String incomeText;
@override@JsonKey() final  String incomeCategoryKey;
@override@JsonKey() final  bool incomeSaved;
 final  List<ExpenseDraft> _expenses;
@override@JsonKey() List<ExpenseDraft> get expenses {
  if (_expenses is EqualUnmodifiableListView) return _expenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenses);
}

@override final  OnboardingSummary? summary;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingStateCopyWith<_OnboardingState> get copyWith => __$OnboardingStateCopyWithImpl<_OnboardingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&const DeepCollectionEquality().equals(other.countries, _countries)&&const DeepCollectionEquality().equals(other.currencies, _currencies)&&const DeepCollectionEquality().equals(other.institutions, _institutions)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.currencyCode, currencyCode) || other.currencyCode == currencyCode)&&(identical(other.savedCurrency, savedCurrency) || other.savedCurrency == savedCurrency)&&(identical(other.cashText, cashText) || other.cashText == cashText)&&(identical(other.institutionCode, institutionCode) || other.institutionCode == institutionCode)&&(identical(other.customCard, customCard) || other.customCard == customCard)&&(identical(other.customCardName, customCardName) || other.customCardName == customCardName)&&(identical(other.last4, last4) || other.last4 == last4)&&(identical(other.cardBalanceText, cardBalanceText) || other.cardBalanceText == cardBalanceText)&&(identical(other.cashSaved, cashSaved) || other.cashSaved == cashSaved)&&(identical(other.cardSaved, cardSaved) || other.cardSaved == cardSaved)&&(identical(other.cashAccountId, cashAccountId) || other.cashAccountId == cashAccountId)&&(identical(other.cardAccountId, cardAccountId) || other.cardAccountId == cardAccountId)&&(identical(other.savedCash, savedCash) || other.savedCash == savedCash)&&(identical(other.savedCardBalance, savedCardBalance) || other.savedCardBalance == savedCardBalance)&&(identical(other.cardReady, cardReady) || other.cardReady == cardReady)&&(identical(other.periodType, periodType) || other.periodType == periodType)&&(identical(other.incomeText, incomeText) || other.incomeText == incomeText)&&(identical(other.incomeCategoryKey, incomeCategoryKey) || other.incomeCategoryKey == incomeCategoryKey)&&(identical(other.incomeSaved, incomeSaved) || other.incomeSaved == incomeSaved)&&const DeepCollectionEquality().equals(other.expenses, _expenses)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,loading,saving,errorCode,const DeepCollectionEquality().hash(_countries),const DeepCollectionEquality().hash(_currencies),const DeepCollectionEquality().hash(_institutions),const DeepCollectionEquality().hash(_categories),countryCode,currencyCode,savedCurrency,cashText,institutionCode,customCard,customCardName,last4,cardBalanceText,cashSaved,cardSaved,cashAccountId,cardAccountId,savedCash,savedCardBalance,cardReady,periodType,incomeText,incomeCategoryKey,incomeSaved,const DeepCollectionEquality().hash(_expenses),summary]);
}

@override
String toString() {
    return 'OnboardingState(loading: $loading, saving: $saving, errorCode: $errorCode, countries: $countries, currencies: $currencies, institutions: $institutions, categories: $categories, countryCode: $countryCode, currencyCode: $currencyCode, savedCurrency: $savedCurrency, cashText: $cashText, institutionCode: $institutionCode, customCard: $customCard, customCardName: $customCardName, last4: $last4, cardBalanceText: $cardBalanceText, cashSaved: $cashSaved, cardSaved: $cardSaved, cashAccountId: $cashAccountId, cardAccountId: $cardAccountId, savedCash: $savedCash, savedCardBalance: $savedCardBalance, cardReady: $cardReady, periodType: $periodType, incomeText: $incomeText, incomeCategoryKey: $incomeCategoryKey, incomeSaved: $incomeSaved, expenses: $expenses, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$OnboardingStateCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory _$OnboardingStateCopyWith(_OnboardingState value, $Res Function(_OnboardingState) _then) = __$OnboardingStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, bool saving, String? errorCode, List<Country> countries, List<CurrencyOption> currencies, List<Institution> institutions, List<Category> categories, String? countryCode, String? currencyCode, String? savedCurrency, String cashText, String? institutionCode, bool customCard, String customCardName, String last4, String cardBalanceText, bool cashSaved, bool cardSaved, String? cashAccountId, String? cardAccountId, String? savedCash, String? savedCardBalance, bool cardReady, PeriodType periodType, String incomeText, String incomeCategoryKey, bool incomeSaved, List<ExpenseDraft> expenses, OnboardingSummary? summary
});




}
/// @nodoc
class __$OnboardingStateCopyWithImpl<$Res>
    implements _$OnboardingStateCopyWith<$Res> {
  __$OnboardingStateCopyWithImpl(this._self, this._then);

  final _OnboardingState _self;
  final $Res Function(_OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? saving = null,Object? errorCode = freezed,Object? countries = null,Object? currencies = null,Object? institutions = null,Object? categories = null,Object? countryCode = freezed,Object? currencyCode = freezed,Object? savedCurrency = freezed,Object? cashText = null,Object? institutionCode = freezed,Object? customCard = null,Object? customCardName = null,Object? last4 = null,Object? cardBalanceText = null,Object? cashSaved = null,Object? cardSaved = null,Object? cashAccountId = freezed,Object? cardAccountId = freezed,Object? savedCash = freezed,Object? savedCardBalance = freezed,Object? cardReady = null,Object? periodType = null,Object? incomeText = null,Object? incomeCategoryKey = null,Object? incomeSaved = null,Object? expenses = null,Object? summary = freezed,}) {
  return _then(_OnboardingState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<Country>,currencies: null == currencies ? _self._currencies : currencies // ignore: cast_nullable_to_non_nullable
as List<CurrencyOption>,institutions: null == institutions ? _self._institutions : institutions // ignore: cast_nullable_to_non_nullable
as List<Institution>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,currencyCode: freezed == currencyCode ? _self.currencyCode : currencyCode // ignore: cast_nullable_to_non_nullable
as String?,savedCurrency: freezed == savedCurrency ? _self.savedCurrency : savedCurrency // ignore: cast_nullable_to_non_nullable
as String?,cashText: null == cashText ? _self.cashText : cashText // ignore: cast_nullable_to_non_nullable
as String,institutionCode: freezed == institutionCode ? _self.institutionCode : institutionCode // ignore: cast_nullable_to_non_nullable
as String?,customCard: null == customCard ? _self.customCard : customCard // ignore: cast_nullable_to_non_nullable
as bool,customCardName: null == customCardName ? _self.customCardName : customCardName // ignore: cast_nullable_to_non_nullable
as String,last4: null == last4 ? _self.last4 : last4 // ignore: cast_nullable_to_non_nullable
as String,cardBalanceText: null == cardBalanceText ? _self.cardBalanceText : cardBalanceText // ignore: cast_nullable_to_non_nullable
as String,cashSaved: null == cashSaved ? _self.cashSaved : cashSaved // ignore: cast_nullable_to_non_nullable
as bool,cardSaved: null == cardSaved ? _self.cardSaved : cardSaved // ignore: cast_nullable_to_non_nullable
as bool,cashAccountId: freezed == cashAccountId ? _self.cashAccountId : cashAccountId // ignore: cast_nullable_to_non_nullable
as String?,cardAccountId: freezed == cardAccountId ? _self.cardAccountId : cardAccountId // ignore: cast_nullable_to_non_nullable
as String?,savedCash: freezed == savedCash ? _self.savedCash : savedCash // ignore: cast_nullable_to_non_nullable
as String?,savedCardBalance: freezed == savedCardBalance ? _self.savedCardBalance : savedCardBalance // ignore: cast_nullable_to_non_nullable
as String?,cardReady: null == cardReady ? _self.cardReady : cardReady // ignore: cast_nullable_to_non_nullable
as bool,periodType: null == periodType ? _self.periodType : periodType // ignore: cast_nullable_to_non_nullable
as PeriodType,incomeText: null == incomeText ? _self.incomeText : incomeText // ignore: cast_nullable_to_non_nullable
as String,incomeCategoryKey: null == incomeCategoryKey ? _self.incomeCategoryKey : incomeCategoryKey // ignore: cast_nullable_to_non_nullable
as String,incomeSaved: null == incomeSaved ? _self.incomeSaved : incomeSaved // ignore: cast_nullable_to_non_nullable
as bool,expenses: null == expenses ? _self._expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<ExpenseDraft>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OnboardingSummary?,
  ));
}


}

// dart format on

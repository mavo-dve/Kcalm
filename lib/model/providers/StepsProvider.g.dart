// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'StepsProvider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(steps)
final stepsProvider = StepsProvider._();

final class StepsProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  StepsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stepsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stepsHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return steps(ref);
  }
}

String _$stepsHash() => r'4c85a67eac7c514f51be80786d56fc5d532bcddf';

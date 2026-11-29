// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'WeightProvider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Weights)
final weightsProvider = WeightsProvider._();

final class WeightsProvider
    extends $AsyncNotifierProvider<Weights, List<WeightEntry>> {
  WeightsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weightsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weightsHash();

  @$internal
  @override
  Weights create() => Weights();
}

String _$weightsHash() => r'452dd46a36f3d8a99df5910f468fbc2ab14b949c';

abstract class _$Weights extends $AsyncNotifier<List<WeightEntry>> {
  FutureOr<List<WeightEntry>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<WeightEntry>>, List<WeightEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<WeightEntry>>, List<WeightEntry>>,
              AsyncValue<List<WeightEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

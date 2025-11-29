// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$profileRepositoryHash() => r'c186656edbcf3e36f3685dd2ad0a5354daf300a9';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ProfileRepository
    extends BuildlessAutoDisposeAsyncNotifier<Map<String, dynamic>> {
  late final String userId;

  FutureOr<Map<String, dynamic>> build(
    String userId,
  );
}

/// See also [ProfileRepository].
@ProviderFor(ProfileRepository)
const profileRepositoryProvider = ProfileRepositoryFamily();

/// See also [ProfileRepository].
class ProfileRepositoryFamily extends Family<AsyncValue<Map<String, dynamic>>> {
  /// See also [ProfileRepository].
  const ProfileRepositoryFamily();

  /// See also [ProfileRepository].
  ProfileRepositoryProvider call(
    String userId,
  ) {
    return ProfileRepositoryProvider(
      userId,
    );
  }

  @override
  ProfileRepositoryProvider getProviderOverride(
    covariant ProfileRepositoryProvider provider,
  ) {
    return call(
      provider.userId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'profileRepositoryProvider';
}

/// See also [ProfileRepository].
class ProfileRepositoryProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ProfileRepository, Map<String, dynamic>> {
  /// See also [ProfileRepository].
  ProfileRepositoryProvider(
    String userId,
  ) : this._internal(
          () => ProfileRepository()..userId = userId,
          from: profileRepositoryProvider,
          name: r'profileRepositoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$profileRepositoryHash,
          dependencies: ProfileRepositoryFamily._dependencies,
          allTransitiveDependencies:
              ProfileRepositoryFamily._allTransitiveDependencies,
          userId: userId,
        );

  ProfileRepositoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  FutureOr<Map<String, dynamic>> runNotifierBuild(
    covariant ProfileRepository notifier,
  ) {
    return notifier.build(
      userId,
    );
  }

  @override
  Override overrideWith(ProfileRepository Function() create) {
    return ProviderOverride(
      origin: this,
      override: ProfileRepositoryProvider._internal(
        () => create()..userId = userId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ProfileRepository,
      Map<String, dynamic>> createElement() {
    return _ProfileRepositoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProfileRepositoryProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ProfileRepositoryRef
    on AutoDisposeAsyncNotifierProviderRef<Map<String, dynamic>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _ProfileRepositoryProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ProfileRepository,
        Map<String, dynamic>> with ProfileRepositoryRef {
  _ProfileRepositoryProviderElement(super.provider);

  @override
  String get userId => (origin as ProfileRepositoryProvider).userId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package

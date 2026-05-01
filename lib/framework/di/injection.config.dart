// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:all_concepts_practice/framework/provider/network/dio/dio_client.dart'
    as _i1030;
import 'package:all_concepts_practice/framework/provider/network/dio/dio_interceptor.dart'
    as _i178;
import 'package:all_concepts_practice/framework/provider/network/dio/dio_module.dart'
    as _i948;
import 'package:all_concepts_practice/framework/repository/Trip/contract/tripContract.dart'
    as _i305;
import 'package:all_concepts_practice/framework/repository/Trip/repository/tripRepository.dart'
    as _i994;
import 'package:all_concepts_practice/ui/routing/delegate.dart' as _i384;
import 'package:all_concepts_practice/ui/routing/navigation_stack_item.dart'
    as _i83;
import 'package:all_concepts_practice/ui/routing/parser.dart' as _i1034;
import 'package:all_concepts_practice/ui/routing/stack.dart' as _i162;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:flutter_riverpod/flutter_riverpod.dart' as _i729;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i178.AuthInterceptor>(() => _i178.AuthInterceptor());
    gh.factoryParam<
      _i162.NavigationStack,
      List<_i83.NavigationStackItem>,
      dynamic
    >((items, _) => _i162.NavigationStack(items));
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.dio(gh<_i178.AuthInterceptor>()),
    );
    gh.factoryParam<_i384.MainRouterDelegate, _i162.NavigationStack, dynamic>(
      (stack, _) => _i384.MainRouterDelegate(stack),
    );
    gh.factoryParam<
      _i1034.MainRouterInformationParser,
      _i729.WidgetRef,
      _i409.BuildContext
    >((ref, context) => _i1034.MainRouterInformationParser(ref, context));
    gh.lazySingleton<_i1030.DioClient>(() => _i1030.DioClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i305.TripContract>(
      () => _i994.TripRepository(gh<_i1030.DioClient>()),
    );
    return this;
  }
}

class _$DioModule extends _i948.DioModule {}

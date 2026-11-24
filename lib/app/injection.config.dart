// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:medication_reminder/core/database/database.dart' as _i571;
import 'package:medication_reminder/core/network/auth_token_manager.dart'
    as _i567;
import 'package:medication_reminder/core/network/dio_client.dart' as _i682;
import 'package:medication_reminder/core/notifications/notification_service.dart'
    as _i684;
import 'package:medication_reminder/core/permissions/reliability_checker.dart'
    as _i779;
import 'package:medication_reminder/core/utils/clock.dart' as _i79;
import 'package:medication_reminder/core/utils/logger.dart' as _i1001;
import 'package:medication_reminder/features/medication/data/repositories/medication_repository_impl.dart'
    as _i394;
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart'
    as _i883;
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart'
    as _i952;
import 'package:medication_reminder/features/schedule/data/repositories/dose_event_repository_impl.dart'
    as _i716;
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart'
    as _i311;
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart'
    as _i340;
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart'
    as _i540;
import 'package:medication_reminder/features/schedule/presentation/bloc/today_schedule_bloc.dart'
    as _i749;
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart'
    as _i165;
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart'
    as _i972;
import 'package:medication_reminder/features/sync/domain/usecases/sync_worker.dart'
    as _i665;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i340.DoseOccurrenceGenerator>(
        () => _i340.DoseOccurrenceGenerator());
    gh.singleton<_i571.AppDatabase>(() => _i571.AppDatabase());
    gh.singleton<_i567.AuthTokenManager>(() => _i567.AuthTokenManager());
    gh.singleton<_i684.NotificationService>(() => _i684.NotificationService());
    gh.singleton<_i779.ReliabilityChecker>(() => _i779.ReliabilityChecker());
    gh.singleton<_i165.SettingsCubit>(() => _i165.SettingsCubit());
    gh.lazySingleton<_i1001.Logger>(() => _i1001.AppLogger());
    gh.singleton<_i682.DioClient>(
        () => _i682.DioClient(gh<_i567.AuthTokenManager>()));
    gh.lazySingleton<_i972.RemoteDataSource>(() => _i972.HttpRemoteDataSource(
          gh<_i682.DioClient>(),
          gh<_i567.AuthTokenManager>(),
        ));
    gh.lazySingleton<_i79.Clock>(() => _i79.SystemClock());
    gh.lazySingleton<_i883.MedicationRepository>(() =>
        _i394.MedicationRepositoryImpl(database: gh<_i571.AppDatabase>()));
    gh.lazySingleton<_i311.DoseEventRepository>(
        () => _i716.DoseEventRepositoryImpl(database: gh<_i571.AppDatabase>()));
    gh.factory<_i665.SyncWorker>(() => _i665.SyncWorker(
          gh<_i571.AppDatabase>(),
          gh<_i972.RemoteDataSource>(),
        ));
    gh.factory<_i952.MedicationBloc>(
        () => _i952.MedicationBloc(gh<_i883.MedicationRepository>()));
    gh.factory<_i540.ReminderPlanner>(() => _i540.ReminderPlanner(
          gh<_i684.NotificationService>(),
          gh<_i883.MedicationRepository>(),
          gh<_i311.DoseEventRepository>(),
          gh<_i340.DoseOccurrenceGenerator>(),
        ));
    gh.factory<_i749.TodayScheduleBloc>(() => _i749.TodayScheduleBloc(
          gh<_i311.DoseEventRepository>(),
          gh<_i883.MedicationRepository>(),
          gh<_i684.NotificationService>(),
        ));
    return this;
  }
}

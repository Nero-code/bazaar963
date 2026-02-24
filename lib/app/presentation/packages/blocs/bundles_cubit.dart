import 'package:bazaar963/app/domain/entities/bundle.dart';
import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bundles_cubit.freezed.dart';
part 'bundles_state.dart';

class BundlesCubit extends Cubit<BundlesState> {
  final AdsUsecases _usecases;
  BundlesCubit(this._usecases) : super(const BundlesState.initial());

  Future<void> getBundles() async {
    emit(const .loading());
    final either = await _usecases.getBundles();
    either.fold((l) => emit(.failure(failure: l)), (r) => emit(.success(bundles: r)));
  }
}

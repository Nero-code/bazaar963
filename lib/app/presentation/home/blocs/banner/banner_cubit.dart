import 'package:bazaar963/app/domain/entities/banner.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'banner_cubit.freezed.dart';
part 'banner_state.dart';

class BannerCubit extends Cubit<BannerState> {
  final AdsUsecases _usecases;
  BannerCubit(this._usecases) : super(const BannerState.initial());
  Future<void> getBanners() async {
    emit(const BannerState.loading());
    final either = await _usecases.getBanners();
    either.fold((l) => emit(BannerState.failure(failure: l)), (r) => emit(BannerState.success(banners: r)));
  }
}

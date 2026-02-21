import 'package:bazaar963/app/domain/entities/extras/extra.dart';
import 'package:bazaar963/app/domain/usecases/ads_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'filters_cubit.freezed.dart';
part 'filters_state.dart';

class FiltersCubit extends Cubit<FiltersState> {
  final AdsUsecases _usecases;
  FiltersCubit(this._usecases)
    : super(
        const FiltersState.initial(
          extra: Extra(cities: [], models: [], manufacturers: []),
        ),
      );

  Future<void> getExtras() async {
    final either = await _usecases.getExtras();
    either.fold((l) => null, (r) => emit(state.copyWith(extra: r)));
  }
}

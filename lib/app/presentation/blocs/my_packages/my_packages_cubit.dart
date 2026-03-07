import 'package:bazaar963/app/domain/entities/package.dart';
import 'package:bazaar963/app/domain/usecases/account_usecases.dart';
import 'package:bazaar963/core/errors/package_failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_packages_cubit.freezed.dart';
part 'my_packages_state.dart';

class MyPackagesCubit extends Cubit<MyPackagesState> {
  final AccountUsecases _usecases;
  MyPackagesCubit(this._usecases) : super(const MyPackagesState.initial());

  void getMyPackage() async {
    emit(const .loading());
    final either = await _usecases.getMyPackage();
    either.fold((l) => emit(.failure(failure: l)), (r) => emit(.success(pack: r)));
  }
}

import 'package:bazaar963/app/presentation/home/blocs/requests/requests_cubit.dart';
import 'package:bazaar963/app/presentation/home/widgets/publish_request_widget.dart';
import 'package:bazaar963/core/errors/ads_failures.dart';
import 'package:bazaar963/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyAdsPage extends StatelessWidget {
  const MyAdsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => RequestsCubit(sl())..getRequests(),
      child: BlocBuilder<RequestsCubit, RequestsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.hasError) {
            return Center(
              child: Text(
                state.failure?.when(
                      noInternetConnection: () => 'noInternetConnection',
                      unexpectedError: () => 'unexpectedError',
                      noMoreContent: () => 'noMoreContent',
                      serverError: () => 'serverError',
                    ) ??
                    'unknown error',
              ),
            );
          }
          if (state.requests.isEmpty) {
            return const Center(child: Text('No ads found'));
          }
          return ListView(children: state.requests.map((e) => PublishRequestWidget()).toList());
        },
      ),
    );
  }
}

import 'package:bazaar963/app/presentation/publish/blocs/publish/publish_cubit.dart';
import 'package:bazaar963/app/presentation/publish/blocs/upload/upload_cubit.dart';
import 'package:bazaar963/core/themes/light_theme.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UploadDialog extends StatelessWidget {
  const UploadDialog({super.key, this.publishRequestId});
  final int? publishRequestId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(Icons.upload, color: Colors.green, size: 50),
      title: Text(l10n.uploading),
      content: BlocBuilder<UploadCubit, UploadState>(
        builder: (context, state) => state.when(
          initial: () => const SizedBox(),
          progress: (progress, isDone, images) => Column(
            mainAxisSize: .min,
            spacing: 10,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width,
                height: 70,
                child: Stack(
                  alignment: .center,
                  children: [
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: CircularProgressIndicator(
                        strokeCap: .round,
                        strokeWidth: 7,
                        color: AppColors.bluePrimary,
                        backgroundColor: Colors.grey.shade200,
                        value: state.when(
                          initial: () => null,
                          progress: (progress, isDone, images) => isDone ? 1 : progress,
                          error: (message) => 0,
                        ),
                      ),
                    ),
                    Text(
                      state.maybeWhen(
                        progress: (progress, isDone, images) => '${(progress * 100).toInt()}%',
                        orElse: () => '0%',
                      ),
                    ),
                  ],
                ),
              ),

              if (isDone)
                ElevatedButton(
                  onPressed: () async {
                    final request = state.whenOrNull(progress: (progress, isDone, images) => images) ?? [];
                    if (request.isNotEmpty) {
                      await context.read<PublishCubit>().updateRequestWithImages(request);
                    }
                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text(l10n.ok),
                ),
            ],
          ),
          error: (message) => Column(
            mainAxisSize: .min,
            children: [
              Text(l10n.noInternetConnection),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: Text(l10n.ok)),
            ],
          ),
        ),
      ),
    );
  }
}

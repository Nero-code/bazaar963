import 'package:bazaar963/app/domain/entities/publish/publish_image.dart';
import 'package:bazaar963/app/presentation/publish/widgets/photo_widget.dart';
import 'package:bazaar963/core/constants/api_routes.dart';
import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoGallery extends StatefulWidget {
  const PhotoGallery({
    super.key,
    required this.initialVehicleImages,
    required this.onAddImages,
    required this.onRemoveImage,
    required this.onSave,
    this.validator,
  });

  final void Function() onAddImages;
  final void Function(int i) onRemoveImage;
  final String? Function(List<PublishImage>? value)? validator;
  final void Function(List<PublishImage> value) onSave;

  final List<PublishImage> initialVehicleImages;

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  final List<PublishImage> vehicleImages = [];

  @override
  void initState() {
    super.initState();
    print('------------photo gallery------------');
    print(widget.initialVehicleImages);
    print('-------------------------------------');
    vehicleImages.addAll(widget.initialVehicleImages);
  }

  @override
  void didUpdateWidget(covariant PhotoGallery oldWidget) {
    vehicleImages.clear();
    vehicleImages.addAll(widget.initialVehicleImages);
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    print('------------photo gallery------------');
    print(vehicleImages);
    print('-------------------------------------');
    final l10n = AppLocalizations.of(context)!;
    return FormField<List<PublishImage>>(
      initialValue: vehicleImages,
      onSaved: (newValue) => widget.onSave(newValue!),
      validator: widget.validator,
      builder: (field) {
        return SizedBox(
          height: 120.w,
          child: ReorderableListView.builder(
            proxyDecorator: (child, index, animation) => Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, offset: Offset(0, 2.w), blurRadius: 4, spreadRadius: 1),
                ],
                borderRadius: BorderRadius.circular(8.r),
                image: DecorationImage(
                  image: NetworkImage('${ApiRoutes.domain}/${vehicleImages[index].url}'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            scrollDirection: Axis.horizontal,
            itemCount: vehicleImages.length + 1,
            buildDefaultDragHandles: false, //  We'll use our own handles,
            itemBuilder: (context, index) {
              if (index == vehicleImages.length) {
                // This is the 'Add Photo' button. It should not be reorderable.
                return Container(
                  key: const ValueKey('add_photo_button'),
                  child: Padding(
                    padding: EdgeInsets.all(8.w),
                    child: InkWell(
                      onTap: widget.onAddImages,
                      child: Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(width: 2.w, color: Theme.of(context).primaryColor),
                        ),
                        child: Center(
                          child: Icon(Icons.add_a_photo, size: 40.r, color: Theme.of(context).primaryColor),
                        ),
                      ),
                    ),
                  ),
                );
              }

              // These are the image previews.
              return ReorderableDelayedDragStartListener(
                key: ValueKey(vehicleImages[index].url),
                index: index,
                child: PhotoWidget(
                  vehicleImage: vehicleImages[index],
                  onRemoveImage: widget.onRemoveImage,
                  index: index,
                  l10n: l10n,
                ),
              );
            },
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (newIndex > vehicleImages.length) {
                  newIndex = vehicleImages.length;
                }
                if (oldIndex < newIndex) {
                  newIndex -= 1;
                }
                final item = vehicleImages.removeAt(oldIndex);
                vehicleImages.insert(newIndex, item);
                field.didChange(vehicleImages);
              });
            },
          ),
        );
      },
    );
  }
}

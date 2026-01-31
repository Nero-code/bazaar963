import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AdWidget extends StatelessWidget {
  const AdWidget({super.key, required this.onTap});
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: onTap,
        borderRadius: .circular(10),
        child: Container(
          decoration: BoxDecoration(borderRadius: .circular(10), border: .all(width: .5)),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AspectRatio(
                aspectRatio: 17 / 10, // 1.696078431
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  child: CachedNetworkImage(imageUrl: 'https://placehold.co/600x400.png'),
                ),
              ),
              Text(
                'Ad title here',
                maxLines: 1,
                overflow: .ellipsis,
                style: TextStyle(fontWeight: .bold),
              ),

              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text('\$14,000'),
                          Row(children: [Text('السويداء'), Icon(Icons.location_on, size: 15)]),
                          Row(spacing: 5, children: [Text('000'), Icon(Icons.visibility, size: 15)]),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: 35,
                        height: 35,
                        child: IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border), padding: .zero),
                      ),
                      SizedBox(
                        width: 35,
                        height: 35,
                        child: IconButton(onPressed: () {}, icon: Icon(Icons.share), padding: .zero),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

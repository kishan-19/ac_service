import 'package:ac_service/constant/colors.dart';
import 'package:ac_service/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ImageGalleryView extends StatefulWidget {
  final List<dynamic> images;
  final int initialIndex;

  const ImageGalleryView({
    super.key,
    required this.images,
    this.initialIndex = 0,
  });

  @override
  State<ImageGalleryView> createState() =>
      _ImageGalleryViewState();
}

class _ImageGalleryViewState extends State<ImageGalleryView> {
  late PageController _controller;
  int currentIndex = 0;

  @override
  void initState() {
    currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: black,
      statusBarIconBrightness: Brightness.light, // Android
      statusBarBrightness: Brightness.dark, // iOS
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
    ));
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: GestureDetector(behavior: HitTestBehavior.opaque,onTap: (){
            Navigator.pop(context);
          },child: getBackArrow(color: white)),
        ),
      
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
      
            /// IMAGE VIEW
            GestureDetector(
              onVerticalDragEnd: (details) {
                if (details.primaryVelocity != null &&
                    details.primaryVelocity! > 300) {
                  Navigator.pop(context); // swipe down to close
                }
              },
              child: PageView.builder(
                controller: _controller,
                itemCount: widget.images.length,
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                itemBuilder: (context, index) {
                  final image = widget.images[index];
      
                  return Center(
                    child: InteractiveViewer(
                      child: Image.network(
                        image.url,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) {
                          return Image.asset(
                            "assets/images/ic_placeholder_image.png",
                            fit: BoxFit.contain,
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
      
            /// DOT INDICATOR (CUSTOM)
            if (widget.images.length > 1)
              Positioned(
                bottom: 20,
                child: Row(
                  children: List.generate(
                    widget.images.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: currentIndex == index ? 10 : 6,
                      height: 8,
                      decoration: BoxDecoration(
                        color: currentIndex == index
                            ? Colors.white
                            : Colors.white54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));

    _controller.dispose();
    super.dispose();
  }
}

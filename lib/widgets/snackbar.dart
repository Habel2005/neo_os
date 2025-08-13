  import 'package:flutter/material.dart';

void showCustomSnackBar(BuildContext context, String message) {
    OverlayState? overlayState = Overlay.of(context);
    OverlayEntry overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 50.0, // Adjust position as needed
        left: 20.0,
        right: 20.0,
        child: Material(
          color: Colors.black87, // Customize appearance
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              message,
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );

    overlayState.insert(overlayEntry);

    // Remove the overlay after a delay
    Future.delayed(Duration(seconds: 3)).then((_) {
      overlayEntry.remove();
    });
  }
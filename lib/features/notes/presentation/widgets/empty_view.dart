import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 16.0,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.hourglass_empty_outlined,
            size: 24.0,
            color: Theme.of(context).colorScheme.primary,
          ),
          const Opacity(
            opacity: 0.6,
            child: Text("Note hasn't been added yet!"),
          ),
        ],
      ),
    );
  }
}

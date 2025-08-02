import 'package:flutter/material.dart';

class CommonDropdownStreamBuilder<T> extends StatelessWidget {
  final Stream<List<T>> stream;
  final String? labelText;
  final String noDataText;
  final String Function(T) getLabel;
  final dynamic Function(T) getValue;
  final void Function(dynamic)? onChanged;
  final double width;

  const CommonDropdownStreamBuilder({
    super.key,
    required this.stream,
    required this.getLabel,
    required this.getValue,
    required this.noDataText,
    this.onChanged,
    this.labelText,
    this.width = 180,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<T>>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Text(noDataText);
        }

        final data = snapshot.data!;
        return SizedBox(
          width: width,
          child: DropdownButtonFormField<dynamic>(
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: labelText,
            ),
            items: data.map((item) {
              return DropdownMenuItem(
                value: getValue(item),
                child: Text(getLabel(item), overflow: TextOverflow.ellipsis),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        );
      },
    );
  }
}
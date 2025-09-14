import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';

class TableActionButtons extends StatelessWidget {
  const TableActionButtons({
    super.key,
    this.view = true,
    this.edit = false,
    this.delete = false,
    this.onViewPressed,
    this.onEditPressed,
    this.onDeletePressed,
  });

  //Flag to determine whether the view button is enabled
  final bool view;

  //Flag to determine whether the edit button is enabled
  final bool edit;

  //Flag to determine whether the delete button is enabled
  final bool delete;

  //Callback function to handle the view button press
  final VoidCallback? onViewPressed;

  //Callback function to handle the edit button press
  final VoidCallback? onEditPressed;

  //Callback function to handle the delete button press
  final VoidCallback? onDeletePressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (view)
          Tooltip(
            message: 'View',
            child: IconButton(
              onPressed: onViewPressed,
              icon: const Icon(Iconsax.eye, color: LColors.success),
            ),
          ),
        if (edit)
          Tooltip(
            message: 'Edit',
            child: IconButton(
              onPressed: onEditPressed,
              icon: const Icon(Iconsax.edit, color: LColors.primary),
            ),
          ),
        if (delete)
          Tooltip(
            message: 'Delete',
            child: IconButton(
              onPressed: onDeletePressed,
              icon: const Icon(Iconsax.trash, color: LColors.error),
            ),
          ),
      ],
    );
  }
}

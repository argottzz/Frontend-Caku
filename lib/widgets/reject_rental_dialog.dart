import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

Future<String?> showRejectRentalDialog(
  BuildContext context, {
  String? initialReason,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _RejectRentalDialog(initialReason: initialReason),
  );
}

class _RejectRentalDialog extends StatefulWidget {
  const _RejectRentalDialog({this.initialReason});

  final String? initialReason;

  @override
  State<_RejectRentalDialog> createState() => _RejectRentalDialogState();
}

class _RejectRentalDialogState extends State<_RejectRentalDialog> {
  static const int _maxLength = 500;

  late final TextEditingController _controller = TextEditingController(
    text: widget.initialReason ?? '',
  );
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final reason = _controller.text.trim();
    if (reason.isEmpty) {
      setState(() => _error = 'Alasan penolakan wajib diisi.');
      return;
    }
    if (reason.length > _maxLength) {
      setState(() => _error = 'Alasan maksimal $_maxLength karakter.');
      return;
    }
    Navigator.pop(context, reason);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tolak pengajuan'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tuliskan alasan penolakan agar customer memahami keputusan '
              'admin.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              autofocus: true,
              maxLines: 4,
              maxLength: _maxLength,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: 'Alasan penolakan',
                hintText: 'Misalnya: bukti transfer tidak sesuai nominal',
                errorText: _error,
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Pengajuan yang ditolak tidak dapat dikembalikan ke status '
              'sebelumnya.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: _submit,
          child: const Text('Tolak'),
        ),
      ],
    );
  }
}

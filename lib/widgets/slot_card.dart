import 'package:flutter/material.dart';

import '../models/slot_model.dart';
import '../screens/block_slot_screen.dart';
import '../services/api_service.dart';
import 'status_chip.dart';

class SlotCard extends StatefulWidget {
  final SlotModel slot;
  final Function(String)? onBlocked;   
  final VoidCallback? onUnblocked;     

  const SlotCard({
    super.key,
    required this.slot,
    this.onBlocked,
    this.onUnblocked,
  });

  @override
  State<SlotCard> createState() => _SlotCardState();
}

class _SlotCardState extends State<SlotCard> {
  bool isProcessing = false;

  Future<void> _handleTap() async {
    if (widget.slot.status != SlotStatus.open || isProcessing) return;

    final reason = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => BlockSlotScreen(slot: widget.slot),
    );

    if (reason == null) return;

    setState(() => isProcessing = true);

    try {
      await ApiService().blockSlot(slotId: widget.slot.id, reason: reason);
      if (!mounted) return;
      widget.onBlocked?.call(reason);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to block slot: $e")),
      );
    } finally {
      if (mounted) setState(() => isProcessing = false);
    }
  }

  Future<void> _handleUnblock() async {
    if (isProcessing) return;
    setState(() => isProcessing = true);

    try {
      await ApiService().unblockSlot(slotId: widget.slot.id);
      if (!mounted) return;
      widget.onUnblocked?.call();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to unblock slot: $e")),
      );
    } finally {
      if (mounted) setState(() => isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final slot = widget.slot;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: _handleTap,
      child: Card(
        elevation: 1,
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${slot.startTime} - ${slot.endTime}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    StatusChip(status: slot.status),
                    if (slot.status == SlotStatus.blockedSelf &&
                        slot.blockReason != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        slot.blockReason!,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ],
                ),
              ),

              if (isProcessing)
                const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else if (slot.status == SlotStatus.blockedSelf) ...[
                const Icon(Icons.block, color: Colors.orange),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: _handleUnblock,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text("Unblock", style: TextStyle(fontSize: 13)),
                ),
              ] else if (slot.status == SlotStatus.bookedPlatform)
                const Icon(Icons.lock, color: Colors.blue)
              else
                const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../models/slot_model.dart';
import '../screens/block_slot_screen.dart';
import 'status_chip.dart';

class SlotCard extends StatelessWidget {
  final SlotModel slot;

  final Function(String)? onBlocked;

  const SlotCard({
    super.key,
    required this.slot,
    this.onBlocked,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),

      onTap: () async {
        if (slot.status != SlotStatus.open) return;

        final result = await showModalBottomSheet<String>(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (_) => const BlockSlotScreen(),
        );

        if (result != null) {
          onBlocked?.call(result);
        }
      },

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

                    StatusChip(
                      status: slot.status,
                    ),

                    if (slot.status == SlotStatus.blockedSelf &&
                        slot.blockReason != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        slot.blockReason!,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (slot.status == SlotStatus.bookedPlatform)
                const Icon(
                  Icons.lock,
                  color: Colors.blue,
                )
              else if (slot.status == SlotStatus.blockedSelf)
                const Icon(
                  Icons.block,
                  color: Colors.orange,
                )
              else
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: Colors.grey,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
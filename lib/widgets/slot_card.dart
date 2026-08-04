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
        if (slot.status != SlotStatus.available) return;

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      slot.time,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    StatusChip(
                      status: slot.status,
                    ),

                    if (slot.status == SlotStatus.booked) ...[
                      const SizedBox(height: 12),

                      Text(
                        slot.customerName ?? "",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        slot.pujaName ?? "",
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (slot.status == SlotStatus.booked)
                const Icon(
                  Icons.lock,
                  color: Colors.blue,
                )
              else if (slot.status == SlotStatus.offline)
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
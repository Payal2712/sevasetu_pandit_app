import 'slot_model.dart';

class SampleSlots {

static Map<DateTime,List<SlotModel>> slots = {

DateTime(2026,8,5):[

SlotModel(
time:"10:00 AM",
title:"Available Slot",
status:SlotStatus.available
),

SlotModel(
time:"12:30 PM",
title:"Offline Slot",
status:SlotStatus.offline
),

SlotModel(
time:"5:00 PM",
title:"Platform Booking",
status:SlotStatus.booked
),

],

DateTime(2026,8,10):[

SlotModel(
time:"09:30 AM",
title:"Available Slot",
status:SlotStatus.available
),

SlotModel(
time:"03:00 PM",
title:"Platform Booking",
status:SlotStatus.booked
),
],

DateTime(2026,8,15):[

SlotModel(
time:"11:00 AM",
title:"Offline Slot",
status:SlotStatus.offline
),
],
};
}
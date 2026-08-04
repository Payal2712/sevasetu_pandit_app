import 'slot_model.dart';

class SampleSlots {

static Map<DateTime,List<SlotModel>> slots = {

DateTime(2026,8,5):[

SlotModel(
time:"10:00 AM",

status:SlotStatus.available
),

SlotModel(
time:"12:30 PM",

status:SlotStatus.offline
),

SlotModel(
time:"5:00 PM",

status:SlotStatus.booked
),

],

DateTime(2026,8,10):[

SlotModel(
time:"09:30 AM",

status:SlotStatus.available
),

SlotModel(
time:"03:00 PM",

status:SlotStatus.booked
),
],

DateTime(2026,8,15):[

SlotModel(
time:"11:00 AM",

status:SlotStatus.offline
),
],
};
}
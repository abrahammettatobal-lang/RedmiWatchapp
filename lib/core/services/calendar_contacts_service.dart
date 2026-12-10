// SPDX-License-Identifier: AGPL-3.0-or-later
// Ported from Gadgetbridge (XiaomiCalendarService.java, XiaomiPhonebookService.java), AGPL-3.0-or-later.

import '../../domain/models.dart';
import '../protocol/gen/xiaomi.pb.dart';
import '../protocol/gen/xiaomi/wear_calendar.pb.dart';
import '../protocol/gen/xiaomi/wear_contact.pb.dart';
import '../protocol/xiaomi_link.dart';
import 'base.dart';

class CalendarService extends WatchService {
  CalendarService(super.link, super.events);

  static const cmdSet = 1;
  static const maxEvents = 50;

  @override
  int get commandType => CommandType.calendar;

  static Command build(List<CalendarEntry>? events, {int notifyMinutesBefore = 10}) {
    final list = CalendarInfo_List();
    if (events == null) {
      list.disabled = true;
    } else {
      for (final e in events.take(maxEvents)) {
        list.event.add(
          CalendarInfo(
            title: e.title,
            description: '',
            location: e.location,
            start: e.start.millisecondsSinceEpoch ~/ 1000,
            end: e.end.millisecondsSinceEpoch ~/ 1000,
            allDay: e.allDay,
            notifyMinutesBefore: notifyMinutesBefore,
          ),
        );
      }
    }
    return Command(
      type: CommandType.calendar,
      subtype: cmdSet,
      calendar: Calendar(calendarSync: list),
    );
  }

  /// null turns calendar sync off on the watch.
  void sync(List<CalendarEntry>? events) => link.sendCommand(build(events));

  @override
  void handle(Command cmd) {}
}

class PhonebookService extends WatchService {
  PhonebookService(super.link, super.events);

  static const cmdGetContact = 2;
  static const cmdGetContactResponse = 3;
  static const cmdSetContactList = 7;
  static const maxContacts = 10;

  @override
  int get commandType => CommandType.phonebook;

  static Command build(List<WatchContact> contacts) {
    final list = ContactList();
    for (final c in contacts.where((c) => c.name.isNotEmpty && c.number.isNotEmpty).take(maxContacts)) {
      list.contactInfo.add(ContactInfo(displayName: c.name, phoneNumber: c.number));
    }
    return Command(
      type: CommandType.phonebook,
      subtype: cmdSetContactList,
      phonebook: Phonebook(contactList: list),
    );
  }

  void setContacts(List<WatchContact> contacts) => link.sendCommand(build(contacts));

  /// Answers a [ContactLookupRequested]. Pass null when the number is unknown.
  void answerLookup(String number, String? name) => send(
    cmdGetContactResponse,
    (c) => c.phonebook = Phonebook(
      contactInfo: ContactInfo(displayName: name ?? number, phoneNumber: number),
    ),
  );

  @override
  void handle(Command cmd) {
    if (cmd.subtype == cmdGetContact && cmd.phonebook.requestedPhoneNumber.isNotEmpty) {
      emit(ContactLookupRequested(cmd.phonebook.requestedPhoneNumber));
    }
  }
}

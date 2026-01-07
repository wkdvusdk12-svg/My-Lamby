import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class BibleAuthPage extends StatefulWidget {
  const BibleAuthPage({super.key});

  @override
  State<BibleAuthPage> createState() => _BibleAuthPageState();
}

class _BibleAuthPageState extends State<BibleAuthPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Box? _journalBox; // Make nullable to handle async init
  Directory? _appDir;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _initializeAsyncDependencies();
  }

  Future<void> _initializeAsyncDependencies() async {
    // 1. Initialize Date Formatting
    await initializeDateFormatting('ko_KR', null);

    // 2. Initialize Timezone
    tz.initializeTimeZones();

    // 3. Open Hive Box
    // Ensure Hive is initialized (main.dart does this, but safely checking box)
    if (!Hive.isBoxOpen('bible_journal')) {
      _journalBox = await Hive.openBox('bible_journal');
    } else {
      _journalBox = Hive.box('bible_journal');
    }

    // 4. Init App Dir
    final dir = await getApplicationDocumentsDirectory();
    
    // 5. Initialize Notifications
    await _initNotifications();
    
    // 6. Schedule if needed
    if (_journalBox != null) {
      _scheduleNotifications();
    }

    if (mounted) {
      setState(() {
        _appDir = dir;
        _selectedDay = _focusedDay;
      });
    }
  }

  Future<void> _initNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: false,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'daily_reminder_channel',
      'Daily Reminder',
      description: 'Daily reminder to read bible',
      importance: Importance.max,
      playSound: true,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    if (Platform.isIOS) {
      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
    } else if (Platform.isAndroid) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      await androidImplementation?.requestNotificationsPermission();
      await androidImplementation?.requestExactAlarmsPermission();
    }
  }

  Future<void> _scheduleNotifications() async {
    // FIXME: Fix dependencies for flutter_local_notifications
    if (_journalBox == null) return;
    
    // final int hour = _journalBox!.get('alarm_hour', defaultValue: 21);
    // final int minute = _journalBox!.get('alarm_minute', defaultValue: 0);
    // final List<int> days = _journalBox!.get('alarm_days', defaultValue: [1, 2, 3, 4, 5, 6, 7]).cast<int>();

    // await flutterLocalNotificationsPlugin.cancelAll();

    // if (days.isEmpty) return;

    // for (final day in days) {
    //   await flutterLocalNotificationsPlugin.zonedSchedule(
    //     day,
    //     '성경 읽기 습관',
    //     '오늘도 묵상을 기록해 보아요!',
    //     _nextInstanceOfDayAndTime(day, hour, minute),
    //     const NotificationDetails(
    //       android: AndroidNotificationDetails(
    //         'daily_reminder_channel',
    //         'Daily Reminder',
    //         channelDescription: 'Daily reminder to read bible',
    //         importance: Importance.max,
    //         priority: Priority.high,
    //         icon: '@mipmap/ic_launcher',
    //       ),
    //       iOS: DarwinNotificationDetails(
    //         presentAlert: true,
    //         presentBadge: true,
    //         presentSound: true,
    //       ),
    //     ),
    //     androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    //     uiLocalNotificationDateInterpretation:
    //         UILocalNotificationDateInterpretation.absoluteTime,
    //     matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    //   );
    // }
  }

  tz.TZDateTime _nextInstanceOfDayAndTime(int day, int hour, int minute) {
    tz.TZDateTime scheduledDate = _nextInstanceOfTime(hour, minute);
    while (scheduledDate.weekday != day) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  Future<void> _openNotificationSettings() async {
    if (_journalBox == null) return;

    int hour = _journalBox!.get('alarm_hour', defaultValue: 21);
    int minute = _journalBox!.get('alarm_minute', defaultValue: 0);
    List<int> selectedDays = _journalBox!.get('alarm_days', defaultValue: [1, 2, 3, 4, 5, 6, 7]).cast<int>();

    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '알림 설정',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  
                  ListTile(
                    title: const Text('알림 시간'),
                    trailing: Text(
                      TimeOfDay(hour: hour, minute: minute).format(context),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    onTap: () async {
                      final TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay(hour: hour, minute: minute),
                      );
                      if (picked != null) {
                        setModalState(() {
                          hour = picked.hour;
                          minute = picked.minute;
                        });
                      }
                    },
                  ),
                  
                  const Divider(),
                  const SizedBox(height: 10),
                  const Text('요일 선택', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  
                  Wrap(
                    spacing: 8,
                    children: List.generate(7, (index) {
                      final dayIndex = index + 1; // 1=Mon, 7=Sun
                      final dayName = DateFormat.E('ko_KR').format(DateTime(2024, 1, 1).add(Duration(days: index)));
                      final isSelected = selectedDays.contains(dayIndex);
                      
                      return FilterChip(
                        label: Text(dayName),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          setModalState(() {
                            if (selected) {
                              selectedDays.add(dayIndex);
                            } else {
                              selectedDays.remove(dayIndex);
                            }
                            selectedDays.sort();
                          });
                        },
                      );
                    }),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  ElevatedButton(
                    onPressed: () async {
                      await _journalBox!.put('alarm_hour', hour);
                      await _journalBox!.put('alarm_minute', minute);
                      await _journalBox!.put('alarm_days', selectedDays);
                      
                      await _scheduleNotifications();
                      
                      if (context.mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('알림 설정이 저장되었습니다.')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text('저장'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  int _calculateStreak() {
    if (_journalBox == null) return 0;

    final keys = _journalBox!.keys.cast<String>().where((k) => k.contains('-')).toList();
    if (keys.isEmpty) return 0;

    final dates = keys.map((k) => DateTime.parse(k)).toList();
    dates.sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterdayDate = todayDate.subtract(const Duration(days: 1));

    final latest = dates.first;
    final latestDate = DateTime(latest.year, latest.month, latest.day);

    if (latestDate.isBefore(yesterdayDate)) {
      return 0;
    }

    int streak = 1;
    for (int i = 0; i < dates.length - 1; i++) {
      final curr = DateTime(dates[i].year, dates[i].month, dates[i].day);
      final next = DateTime(dates[i+1].year, dates[i+1].month, dates[i+1].day);
      
      final diff = curr.difference(next).inDays;
      
      if (diff == 1) {
        streak++;
      } else if (diff > 1) {
        break;
      }
    }
    return streak;
  }

  @override
  Widget build(BuildContext context) {
    if (_journalBox == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('성경 읽기 습관'),
        centerTitle: true,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _openNotificationSettings,
            tooltip: '알림 설정',
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: _journalBox!.listenable(),
        builder: (context, Box box, _) {
          final int streak = _calculateStreak();

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '🔥 ${streak}일째 말씀 묵상 중!',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ),

              TableCalendar(
                locale: 'ko_KR',
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                currentDay: DateTime.now(),
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: _onDaySelected,
                calendarFormat: CalendarFormat.month,
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, focusedDay) => 
                      _buildCustomCell(context, day, box),
                  selectedBuilder: (context, day, focusedDay) => 
                      _buildCustomCell(context, day, box, isSelected: true),
                  todayBuilder: (context, day, focusedDay) => 
                      _buildCustomCell(context, day, box, isToday: true),
                ),
              ),
              
              const SizedBox(height: 20),
              
              Expanded(
                child: Center(
                  child: Text(
                    '날짜를 탭하여 묵상을 기록하거나 확인하세요.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget? _buildCustomCell(BuildContext context, DateTime day, Box box, {bool isSelected = false, bool isToday = false}) {
    if (_appDir == null) return null;

    final key = DateFormat('yyyy-MM-dd').format(day);
    final data = box.get(key);
    
    if (data != null && data is Map) {
      final String? imagePath = data['imagePath'];
      final String? note = data['note'];
      
      if (imagePath != null && imagePath.isNotEmpty) {
        File imageFile;
        if (imagePath.startsWith('/')) {
          imageFile = File(imagePath);
        } else {
          imageFile = File('${_appDir!.path}/$imagePath');
        }

        return Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected 
                ? Border.all(color: Theme.of(context).primaryColor, width: 2)
                : isToday 
                    ? Border.all(color: Theme.of(context).colorScheme.secondary, width: 2)
                    : null,
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: [
              Image.file(
                imageFile,
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.3),
                colorBlendMode: BlendMode.darken,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
              Center(
                child: Text(
                  '${day.day}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    shadows: [
                      Shadow(
                        blurRadius: 2,
                        color: Colors.black,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      } 
      else if (note != null && note.isNotEmpty) {
        return Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey[300],
            border: isSelected 
                ? Border.all(color: Theme.of(context).primaryColor, width: 2)
                : isToday 
                    ? Border.all(color: Theme.of(context).colorScheme.secondary, width: 2)
                    : null,
          ),
          alignment: Alignment.center,
          child: Text(
            '${day.day}',
            style: TextStyle(
              color: Colors.grey[800],
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        );
      }
    }
    
    return null;
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
    _showEntryDialog(selectedDay);
  }

  Future<void> _showEntryDialog(DateTime date) async {
    if (_journalBox == null) return;

    final key = DateFormat('yyyy-MM-dd').format(date);
    final existingData = _journalBox!.get(key);
    
    String? imagePath;
    String note = '';
    bool isEditMode = false;
    
    if (existingData != null && existingData is Map) {
      isEditMode = true;
      imagePath = existingData['imagePath'];
      note = existingData['note'] ?? '';
    }

    final noteController = TextEditingController(text: note);

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 20,
                right: 20,
                top: 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const IconButton(
                        icon: Icon(Icons.delete, color: Colors.transparent),
                        onPressed: null,
                      ),
                      Text(
                        DateFormat('yyyy년 M월 d일 EEEE', 'ko_KR').format(date),
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      if (isEditMode)
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            final bool? confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('삭제 확인'),
                                content: const Text('정말로 이 기록을 지우시겠습니까?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, false),
                                    child: const Text('취소'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, true),
                                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                                    child: const Text('삭제'),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              await _journalBox!.delete(key);
                              if (context.mounted) {
                                Navigator.pop(context);
                              }
                            }
                          },
                        )
                      else
                        const IconButton(
                          icon: Icon(Icons.delete, color: Colors.transparent),
                          onPressed: null,
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  GestureDetector(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      
                      final ImageSource? source = await showDialog<ImageSource>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('사진 선택'),
                          actions: [
                            TextButton.icon(
                              icon: const Icon(Icons.camera_alt),
                              label: const Text('카메라'),
                              onPressed: () => Navigator.pop(ctx, ImageSource.camera),
                            ),
                            TextButton.icon(
                              icon: const Icon(Icons.photo_library),
                              label: const Text('갤러리'),
                              onPressed: () => Navigator.pop(ctx, ImageSource.gallery),
                            ),
                          ],
                        ),
                      );

                      if (source != null) {
                        final XFile? pickedFile = await picker.pickImage(source: source);
                        
                        if (pickedFile != null) {
                          final Directory appDir = await getApplicationDocumentsDirectory();
                          final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
                          final String localPath = '${appDir.path}/$fileName';
                          
                          await File(pickedFile.path).copy(localPath);
                          
                          setModalState(() {
                            imagePath = fileName;
                          });
                        }
                      }
                    },
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: imagePath == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                                SizedBox(height: 8),
                                Text('사진 추가', style: TextStyle(color: Colors.grey)),
                              ],
                            )
                          : Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.file(
                                  imagePath!.startsWith('/') 
                                      ? File(imagePath!) 
                                      : File('${_appDir!.path}/$imagePath'),
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.grey));
                                  },
                                ),
                                Positioned(
                                  right: 8,
                                  bottom: 8,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  TextField(
                    controller: noteController,
                    decoration: const InputDecoration(
                      labelText: '묵상 노트',
                      hintText: '오늘 어떤 말씀을 묵상하셨나요?',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 3,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  ElevatedButton(
                    onPressed: () {
                      _journalBox!.put(key, {
                        'imagePath': imagePath,
                        'note': noteController.text,
                        'date': date.toIso8601String(),
                      });
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                    child: const Text('저장'),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }
}



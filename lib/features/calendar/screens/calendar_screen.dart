import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../projects/screens/project_detail_screen.dart';


class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  void _showAddProjectSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: Text("프로젝트 추가 (임시)"),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('record book')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _CalendarRow(
              selectedDay: _selectedDay,
              onDaySelected: (d, f) {
                setState(() {
                  _selectedDay = d;
                  _focusedDay = f;
                });
              },
            ),
            const SizedBox(height: 16),
            const _DeadlineButton(),
            const SizedBox(height: 16),
            Expanded(
              child: _RecordList(date: _selectedDay),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddProjectSheet,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CalendarRow extends StatelessWidget {
  final DateTime selectedDay;
  final Function(DateTime, DateTime) onDaySelected;

  const _CalendarRow({
    required this.selectedDay,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 왼쪽 캘린더 자리
        Container(
          width: 200,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Text("캘린더 영역"),
          ),
        ),

        const SizedBox(width: 16),

        // 도넛 차트
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 28,
                  sections: [
                    PieChartSectionData(
                      value: 120,
                      color: Colors.pink,
                      radius: 16,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: 60,
                      color: Colors.blue,
                      radius: 16,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              const Text(
                '3시간',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DeadlineButton extends StatelessWidget {
  const _DeadlineButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: const Text("마감 임박 보기"),
    );
  }
}

class _RecordList extends StatelessWidget {
  final DateTime date;

  const _RecordList({required this.date});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
  child: ListTile(
    title: Text("프로젝트 ${index + 1}"),
    subtitle: Text("선택 날짜: ${date.toLocal().toString().split(' ')[0]}"),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProjectDetailScreen(
            projectId: index + 1,
          ),
        ),
      );
    },
  ),
);

      },
    );
  }
}

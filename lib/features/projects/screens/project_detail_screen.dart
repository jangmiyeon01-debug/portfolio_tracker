import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ProjectDetailScreen extends StatefulWidget {
  final int projectId;

  const ProjectDetailScreen({
    super.key,
    required this.projectId,
  });

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("프로젝트 상세")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          children: [
            PhotoBox(projectId: widget.projectId),
            DescriptionBox(projectId: widget.projectId),
            MemoBox(projectId: widget.projectId),
            FileBox(projectId: widget.projectId),
            LinkBox(projectId: widget.projectId),
            ProgressBox(projectId: widget.projectId),
          ],
        ),
      ),
    );
  }
}

class PhotoBox extends StatelessWidget {
  final int projectId;
  const PhotoBox({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return _BaseBox(title: "대표사진");
  }
}

class DescriptionBox extends StatelessWidget {
  final int projectId;
  const DescriptionBox({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return _BaseBox(title: "설명");
  }
}

class MemoBox extends ConsumerStatefulWidget {
  final int projectId;
  const MemoBox({super.key, required this.projectId});

  @override
  ConsumerState<MemoBox> createState() => _MemoBoxState();
}

class _MemoBoxState extends ConsumerState<MemoBox> {
  Timer? _debounceTimer;

  void _onMemoChanged(String value) {
    _debounceTimer?.cancel();

    _debounceTimer = Timer(
      const Duration(milliseconds: 300),
      () {
        debugPrint("자동 저장: $value");

        // 🔥 나중에 DB 연결할 자리
        // ref.read(projectProvider.notifier)
        //     .updateMemo(widget.projectId, value);
      },
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _BaseBox(
      title: "메모",
      child: TextField(
        maxLines: null,
        onChanged: _onMemoChanged,
        decoration: const InputDecoration(
          border: InputBorder.none,
        ),
      ),
    );
  }
}


class FileBox extends StatefulWidget {
  final int projectId;

  const FileBox({
    super.key,
    required this.projectId,
  });

  @override
  State<FileBox> createState() => _FileBoxState();
}

class _FileBoxState extends State<FileBox> {
  bool _isDragging = false;
  final List<String> _files = [];

  @override
  Widget build(BuildContext context) {
    return DropTarget(
      onDragDone: (detail) async {
        for (final file in detail.files) {
          setState(() {
            _files.add(file.path);
          });

          debugPrint("파일 추가됨: ${file.path}");
        }
      },
      onDragEntered: (_) {
        setState(() => _isDragging = true);
      },
      onDragExited: (_) {
        setState(() => _isDragging = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: _isDragging
              ? Colors.orange.withOpacity(0.7)
              : Colors.orange,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "파일 첨부",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _files.isEmpty
                  ? const Center(
                      child: Text(
                        "파일을 여기로 드래그하세요",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _files.length,
                      itemBuilder: (context, index) {
                        final file = _files[index];
                        return Text(
                          File(file).uri.pathSegments.last,
                          style: const TextStyle(color: Colors.white),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class LinkBox extends StatelessWidget {
  final int projectId;
  const LinkBox({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return _BaseBox(title: "링크");
  }
}

class ProgressBox extends StatelessWidget {
  final int projectId;
  const ProgressBox({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    return _BaseBox(title: "진행도");
  }
}

class _BaseBox extends StatelessWidget {
  final String title;
  final Widget? child;

  const _BaseBox({
    required this.title,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(child: child ?? const SizedBox()),
        ],
      ),
    );
  }
}

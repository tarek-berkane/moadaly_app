import 'package:flutter/material.dart';

// ============================
// MARK: SectionTitle
// ============================
class SectionTitle extends StatelessWidget {
  const SectionTitle({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(color: Colors.grey[800]),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: .bold),
      ),
    );
  }
}

class HeaderCell extends StatelessWidget {
  const HeaderCell({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      alignment: Alignment.center,
      padding: const .all(4),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: .bold),
        textAlign: .center,
      ),
    );
  }
}

// ============================
// MARK: ModuleNameCell
// ============================
class ModuleNameCell extends StatelessWidget {
  const ModuleNameCell({required this.name, super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .centerLeft,
      constraints: const BoxConstraints(minHeight: 60),
      padding: const .symmetric(vertical: 4, horizontal: 8),
      child: Text(name.trim(), style: const TextStyle(fontSize: 12)),
    );
  }
}

class ModuleTextCell extends StatelessWidget {
  const ModuleTextCell({required this.text, this.bold = false, super.key});

  final String text;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .center,
      padding: const .all(4),
      child: Text(
        text,
        textAlign: .center,
        style: TextStyle(fontSize: 11, fontWeight: bold ? .bold : .normal),
      ),
    );
  }
}

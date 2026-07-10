import 'package:flutter/material.dart';
import 'repository.dart';
import 'status.dart';

class ButtonScreen extends StatefulWidget {
  const ButtonScreen({super.key});

  @override
  State<ButtonScreen> createState() => ButtonScreenState();
}

class ButtonScreenState extends State<ButtonScreen> {
  final repo = ButtonRepository();

  ButtonStatus? currentStatus;
  bool isLoading = true;
  bool isSyncing = false;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final data = await repo.getButtonStatus();
      setState(() {
        currentStatus = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  Future<void> toggle() async {
    if (currentStatus == null || isSyncing) return;

    setState(() {
      isSyncing = true;
    });

    bool nextState = !currentStatus!.selected;

    try {
      await repo.updateButtonStatus(nextState);

      setState(() {
        currentStatus = ButtonStatus(
          name: currentStatus!.name,
          selected: nextState,
        );
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to sync.')));
    } finally {
      setState(() {
        isSyncing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Text('Exercise 1'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(child: buildBody()),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const CircularProgressIndicator();
    }

    if (hasError || currentStatus == null) {
      return ElevatedButton(onPressed: fetchData, child: const Text('Retry'));
    }

    return CustomStatusButton(
      name: currentStatus!.name,
      isSelected: currentStatus!.selected,
      isSyncing: isSyncing,
      onTap: toggle,
    );
  }
}

class CustomStatusButton extends StatelessWidget {
  final String name;
  final bool isSelected;
  final bool isSyncing;
  final VoidCallback onTap;

  const CustomStatusButton({
    required this.name,
    required this.isSelected,
    required this.isSyncing,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isSyncing ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1118D7) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color.fromARGB(255, 241, 238, 238)),
        ),
        child: isSyncing
            ? SizedBox(width: 24,height: 24,child: CircularProgressIndicator(color: isSelected ? Colors.white : const Color(0xFF1118D7),strokeWidth: 3,
                ),
              )
            : Text(
                name.toLowerCase(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: isSelected ? Colors.white : Colors.black,
                ),
              ),
      ),
    );
  }
}

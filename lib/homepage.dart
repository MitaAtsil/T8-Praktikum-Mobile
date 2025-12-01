import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas8/themeprovider.dart';
import 'package:tugas8/username_provider.dart';

class Homepage extends StatelessWidget {
const Homepage({super.key});

@override
Widget build(BuildContext context) {
final themeprovider = Provider.of<Themeprovider>(context);
final usernameProvider = Provider.of<UsernameProvider>(context);

TextEditingController controller =
    TextEditingController(text: usernameProvider.username);

return Scaffold(
  appBar: AppBar(
    title: const Text(
      'Pengaturan Username Dan Tema',
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
    elevation: 3,
  ),
  body: ListView(
    padding: const EdgeInsets.all(16),
    children: [
      // ------------------- CARD TEMA -------------------
      Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                themeprovider.isDarkMode
                    ? Icons.dark_mode
                    : Icons.light_mode,
                size: 38,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  "Mode Gelap",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              Switch(
                value: themeprovider.isDarkMode,
                onChanged: (value) => themeprovider.toggleTheme(value),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),

      // ------------------- CARD USERNAME -------------------
      Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Nama Pengguna",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              // TEXTFIELD
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  hintText: "Masukkan nama...",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    usernameProvider.saveUsername(controller.text);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Nama pengguna disimpan"),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Simpan",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      const SizedBox(height: 25),

      // ------------------- DISPLAY NAMA -------------------
      Center(
        child: Text(
          usernameProvider.username.isEmpty
              ? "Belum ada nama disimpan"
              : "Halo, ${usernameProvider.username}! 👋",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  ),
);

}
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'edit_tale_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/tale_provider.dart';
import 'add_tale_screen.dart';
import 'tale_detail_screen.dart';

class TaleListScreen extends StatelessWidget {
  const TaleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tales = context.watch<TaleProvider>().tales;
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Fairy Tales',
            style: GoogleFonts.sacramento(
              fontWeight: FontWeight.bold,
              fontSize: 40,
              color: const Color.fromARGB(255, 183, 58, 108),
            ),
          ),
        ),
      ),
      body: tales.isEmpty
          ? const Center(child: Text('No tales yet. Add one!'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tales.length,
              itemBuilder: (_, i) {
                final tale = tales[i];
                return Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.pink[50], // พื้นหลังพาสเทลชมพูอ่อน
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.pinkAccent.withOpacity(0.3),
                      width: 1.3,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        'assets/images/fairy_icon.png', // <- ใส่รูปใน assets
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      tale.title,
                      style: GoogleFonts.sacramento(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                        color: Color.fromARGB(255, 183, 58, 108),
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tale.genre,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color.fromARGB(221, 234, 136, 178),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tale.aut,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color.fromARGB(221, 234, 136, 178),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tale.story,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Color.fromARGB(221, 105, 105, 105),
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaleDetailScreen(tale: tale),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.grey),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditTaleScreen(tale: tale),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.grey,
                          ),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Delete Tale'),
                                content: Text('Delete "${tale.title}"?'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
                            if (confirm == true) {
                              context.read<TaleProvider>().deleteTale(tale.id!);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('"${tale.title}" deleted'),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddTaleScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}

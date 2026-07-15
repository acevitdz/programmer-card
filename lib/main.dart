import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// Hàm main là điểm khởi chạy đầu tiên của ứng dụng Flutter
void main() {
  runApp(const ProgrammerCardApp());
}

// Widget gốc của toàn bộ ứng dụng
class ProgrammerCardApp extends StatelessWidget {
  const ProgrammerCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Programmer Business Card',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 150, 0, 97),
        ),
        useMaterial3: true,
      ),
      home: const BusinessCardScreen(),
    );
  }
}

// Màn hình danh thiếp lập trình viên
class BusinessCardScreen extends StatelessWidget {
  const BusinessCardScreen({super.key});

  // Gọi điện
  
  Future<void> _callPhone() async {
    final Uri phone = Uri.parse('tel:0388570882');

    if (!await launchUrl(phone)) {
      throw Exception('Không thể gọi điện');
    }
  }

  
  // Gửi Email
  
  Future<void> _sendEmail() async {
    final Uri email = Uri(
      scheme: 'mailto',
      path: '2251061716@e.tlu.edu.vn',
      query: 'subject=Liên hệ từ ứng dụng Flutter',
    );

    if (!await launchUrl(email)) {
      throw Exception('Không thể mở Email');
    }
  }

  
  // Mở GitHub
  
  Future<void> _openGithub() async {
    final Uri github =
        Uri.parse('https://github.com/acevitdz');

    if (!await launchUrl(github)) {
      throw Exception('Không thể mở GitHub');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PROGRAMMER BUSINESS CARD',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              
              // Avatar
              

              const SizedBox(height: 20),

              CircleAvatar(
                radius: 70,
                backgroundColor: Colors.teal.shade100,

                child: CircleAvatar(
                  radius: 65,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: Colors.teal.shade700,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              
              // Thông tin sinh viên

              const Text(
                'VÕ VIỆT ANH',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'MSV: 2251061716',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Lớp: 64CNTT2',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Chuyên ngành: Công nghệ Thông tin',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Đại học Thủy Lợi',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 25),
              // Slogan
              
              Card(
                elevation: 5,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: const [

                      Icon(
                        Icons.lightbulb,
                        color: Colors.orange,
                        size: 45,
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Teacher KTD is number 1',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

            
              // Tiêu đề kỹ năng

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'TECHNICAL SKILLS',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),
                            
              // Danh sách kỹ năng
              

              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,

                children: const [

                  Chip(
                    avatar: Icon(
                      Icons.flutter_dash,
                      color: Colors.blue,
                    ),
                    label: Text('Flutter'),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.code,
                      color: Colors.deepPurple,
                    ),
                    label: Text('Dart'),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.source,
                      color: Colors.orange,
                    ),
                    label: Text('Git'),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.cloud,
                      color: Colors.green,
                    ),
                    label: Text('REST API'),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.storage,
                      color: Colors.red,
                    ),
                    label: Text('SQLite'),
                  ),

                  Chip(
                    avatar: Icon(
                      Icons.design_services,
                      color: Colors.pink,
                    ),
                    label: Text('UI / UX'),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              
              // Liên hệ nhanh
              

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'QUICK CONTACT',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [

                  ActionChip(
                    avatar: const Icon(Icons.call),
                    label: const Text('Call'),
                    onPressed: _callPhone,
                  ),

                  ActionChip(
                    avatar: const Icon(Icons.email),
                    label: const Text('Email'),
                    onPressed: _sendEmail,
                  ),

                  ActionChip(
                    avatar: const Icon(Icons.language),
                    label: const Text('GitHub'),
                    onPressed: _openGithub,
                  ),
                ],
              ),

              const SizedBox(height: 35),

            
              // Thông tin cuối
              

              Card(
                elevation: 4,

                child: ListTile(
                  leading: const Icon(
                    Icons.workspace_premium,
                    color: Colors.teal,
                  ),

                  title: const Text(
                    'Flutter Developer',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: const Text(
                    'Ready to build beautiful cross-platform applications.',
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      
      // Floating Action Button

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,

        child: const Icon(Icons.verified),

        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Xin chào! Tôi là VÕ VIỆT ANH - Flutter Developer.',
              ),
            ),
          );
        },
      ),
    );
  }
}
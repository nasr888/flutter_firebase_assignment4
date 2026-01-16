import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 1. تهيئة Firebase (موجودة)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyFirebaseApp());
}

class MyFirebaseApp extends StatelessWidget {
  const MyFirebaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const UserScreen(),
    );
  }
}

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  // 🔴 المتطلب 1: فورم إدخال البيانات (المتحكمات)
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  // مرجع لمجموعة البيانات في Firebase
  final CollectionReference usersCollection = FirebaseFirestore.instance.collection('users');

  // 🔴 المتطلب 2: حفظ البيانات فعليًا في Firebase
  Future<void> saveData() async {
    // 🔴 المتطلب 5: تحسين شخصي (التحقق من أن الحقول ليست فارغة)
    if (nameController.text.isEmpty || emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال كافة البيانات')),
      );
      return;
    }

    await usersCollection.add({
      'name': nameController.text,
      'email': emailController.text,
    });

    // مسح الحقول بعد الحفظ
    nameController.clear();
    emailController.clear();

    // 🔴 المتطلب 5: تحسين شخصي (رسالة نجاح بعد الحفظ)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ البيانات بنجاح في Firebase')),
    );
  }

  // 🔴 المتطلب 4: حذف البيانات
  Future<void> deleteUser(String id) async {
    await usersCollection.doc(id).delete();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حذف البيانات')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Assignment'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            // 🔴 المتطلب 1: فورم إدخال البيانات (الواجهة)
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'الاسم'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'الإيميل'),
            ),
            const SizedBox(height: 20),
            // 🔴 المتطلب 2: زر الحفظ
            ElevatedButton(
              onPressed: saveData,
              child: const Text('حفظ في Firebase'),
            ),
            const Divider(height: 40),
            const Text('قائمة البيانات المسترجعة:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            // 🔴 المتطلب 3: عرض البيانات من Firebase (قائمة)
            Expanded(
              child: StreamBuilder(
                stream: usersCollection.snapshots(),
                builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      var doc = snapshot.data!.docs[index];
                      return ListTile(
                        title: Text(doc['name']),
                        subtitle: Text(doc['email']),
                        // 🔴 المتطلب 4: زر الحذف
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteUser(doc.id),
                        ),
                      );
                    },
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

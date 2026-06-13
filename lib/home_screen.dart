import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'student_provider.dart';
import 'edit_student_screen.dart';

class HomeScreen extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('User list'),
            ), // appBar

            body: Consumer<StudentProvider>(
                builder: (context, provider, child) {
                    return ListView.builder(
                        itemCount: provider.students.length,
                        itemBuilder: (context, index) {
                            final student = provider.students[index];

                            return ListTile(
                                title: Text('Full name: ${student.firstName} ${student.lastName}'),
                                subtitle: Text('Major: ${student.major} -- Age: ${student.age}'),
                                onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => EditStudentScreen(student: student),
                                        ),
                                    );
                                }
                            );


                        }, // item builder
                    ); // return list view
                }
            ), // consummer

            floatingActionButton: FloatingActionButton(
                onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditStudentScreen(),
                        ),
                    );
                },
                child: Icon(Icons.add),
                tooltip: 'Add student',
            ),
        ); // scaffold
    }
}
import 'package:flutter/material.dart';
import 'package:bloc_crud/models/person_model.dart';

class PersonTile extends StatelessWidget {
  final Person person;
  final VoidCallback onDelete;
  final Function(Map<String, dynamic>) onEdit;

  const PersonTile({
    required this.person,
    required this.onDelete,
    required this.onEdit,
    Key? key,
  }) : super(key: key);

  void _showEditDialog(BuildContext context) {
    final _nameController = TextEditingController(text: person.name);
    final _emailController = TextEditingController(text: person.email);
    final _AgeController = TextEditingController(text: person.age.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit Person'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: _AgeController,
              decoration: InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updated = {
                'name': _nameController.text,
                'email': _emailController.text,
                'age': int.tryParse(_AgeController.text) ?? 0,
              };
              onEdit(updated);
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(person.name),
      subtitle: Text('${person.email} • Age: ${person.age}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => _showEditDialog(context),
          ),
          IconButton(icon: Icon(Icons.delete), onPressed: onDelete),
        ],
      ),
    );
  }
}

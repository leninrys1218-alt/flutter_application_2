import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/user.dart';
import 'package:flutter_application_2/ui/user/add.dart';

class UserDetail extends StatelessWidget {
  final User user;
  const UserDetail({super.key, required this.user});

  void _editar(BuildContext context) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => UserAdd(user: user)),
    );
    if (resultado == true && context.mounted) {
      Navigator.pop(context, true); // avisa a la lista que hubo cambios
    }
  }

  void _eliminar(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content: Text('¿Seguro que deseas eliminar a ${user.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              listUser.removeWhere((u) => u.id == user.id);
              Navigator.pop(context); // cierra el diálogo
              Navigator.pop(
                context,
                true,
              ); // cierra el detalle y avisa a la lista
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle de ${user.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _editar(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _eliminar(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 40, child: Text('${user.id}')),
            const SizedBox(height: 16),
            Text('Nombre: ${user.name}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(
              'Usuario: ${user.username}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text('Email: ${user.email}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(
              'Teléfono: ${user.phone}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

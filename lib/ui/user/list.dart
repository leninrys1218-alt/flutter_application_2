import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/user.dart';
import 'package:flutter_application_2/ui/user/add.dart';
import 'package:flutter_application_2/ui/user/detail.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  void _confirmarBorrado(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content: Text('¿Seguro que deseas eliminar a ${listUser[index].name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              listUser.removeAt(index);
              Navigator.pop(context);
              setState(() {});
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
        title: Text('Mis Usuarios'),
        actions: [
          IconButton(
            onPressed: () async {
              final resultado = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserAdd()),
              );
              if (resultado == true) setState(() {});
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: listUser.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: CircleAvatar(child: Text('${listUser[index].id}')),
            title: Text(listUser[index].name),
            subtitle: Text(listUser[index].username),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () async {
                final resultado = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserAdd(user: listUser[index]),
                  ),
                );
                if (resultado == true) setState(() {});
              },
            ),
            onTap: () async {
              final resultado = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserDetail(user: listUser[index]),
                ),
              );
              if (resultado == true) setState(() {});
            },
            onLongPress: () => _confirmarBorrado(index),
          );
        },
      ),
    );
  }
}

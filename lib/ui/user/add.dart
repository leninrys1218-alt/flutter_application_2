import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/user.dart';

class UserAdd extends StatefulWidget {
  final User? user; // si viene, es edición; si es null, es creación
  const UserAdd({super.key, this.user});

  @override
  State<UserAdd> createState() => _UserAddState();
}

class _UserAddState extends State<UserAdd> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _usernameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;

  bool get _esEdicion => widget.user != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user?.name ?? '');
    _usernameCtrl = TextEditingController(text: widget.user?.username ?? '');
    _emailCtrl = TextEditingController(text: widget.user?.email ?? '');
    _phoneCtrl = TextEditingController(text: widget.user?.phone ?? '');
  }

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      if (_esEdicion) {
        // UPDATE: modifica el usuario existente en la lista
        final index = listUser.indexWhere((u) => u.id == widget.user!.id);
        listUser[index] = User(
          id: widget.user!.id,
          name: _nameCtrl.text,
          username: _usernameCtrl.text,
          email: _emailCtrl.text,
          phone: _phoneCtrl.text,
          website: widget.user!.website,
          address: widget.user!.address,
          company: widget.user!.company,
        );
      } else {
        // CREATE: agrega un usuario nuevo
        final nuevoUsuario = User(
          id: listUser.length + 1,
          name: _nameCtrl.text,
          username: _usernameCtrl.text,
          email: _emailCtrl.text,
          phone: _phoneCtrl.text,
          website: '',
          address: Address(
            street: '',
            suite: '',
            city: '',
            zipcode: '',
            geo: Geo(lat: '', lng: ''),
          ),
          company: Company(name: '', catchPhrase: '', bs: ''),
        );
        listUser.add(nuevoUsuario);
      }
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_esEdicion ? 'Editar Usuario' : 'Agregar Usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Ingrese el nombre' : null,
              ),
              TextFormField(
                controller: _usernameCtrl,
                decoration: const InputDecoration(labelText: 'Usuario'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Ingrese el usuario' : null,
              ),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Ingrese el email' : null,
              ),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Ingrese el teléfono' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardar,
                child: Text(_esEdicion ? 'Actualizar' : 'Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

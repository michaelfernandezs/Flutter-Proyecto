import 'package:first_app_flutter/models/menu_option.dart';
import 'package:first_app_flutter/routes/app_routes.dart';
import 'package:first_app_flutter/widgets/appbar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final options = AppRoutes.options;

    return Scaffold(

      appBar: AppBarWidget(title: 'Componentes'),
      body: CustomListTile(options: options),
      

    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.options,
  });

  final List<MenuOption> options;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final option = options[index];
        return ListTile(
          leading: Icon(option.icon, color: Colors.purple),
          title: Text(option.name),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.purple),
          onTap: () => Navigator.pushNamed(context, option.route),
        );
      },
      separatorBuilder: (_, __) => const Divider(),
      itemCount: options.length,
    );
  }
}

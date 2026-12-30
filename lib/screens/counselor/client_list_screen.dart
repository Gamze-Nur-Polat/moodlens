import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../providers/providers.dart';
import '../../widgets/common.dart';
import 'client_detail_screen.dart';

class ClientListScreen extends ConsumerStatefulWidget {
  const ClientListScreen({super.key});

  @override
  ConsumerState<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends ConsumerState<ClientListScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Danışanlarım')),
    body: PageBody(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Danışan ara',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: AsyncView(
              value: ref
                  .watch(clientsProvider)
                  .whenData(
                    (all) => all
                        .where(
                          (c) =>
                              normalizeForSearch(c.clientName)
                                  .contains(normalizeForSearch(_query.trim())),
                        )
                        .toList(),
                  ),
              isEmpty: (items) => items.isEmpty,
              emptyMessage: _query.isEmpty
                  ? 'Size atanmış danışan yok.'
                  : 'Aramanıza uyan danışan yok.',
              onRetry: () => ref.invalidate(clientsProvider),
              builder: (items) => ListView(
                children: [
                  for (final c in items)
                    ListTile(
                      leading: const Icon(Icons.person_outline),
                      title: Text(c.clientName),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () =>
                          openScreen(context, ClientDetailScreen(client: c)),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

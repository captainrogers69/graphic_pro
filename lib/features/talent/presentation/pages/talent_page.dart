import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/talent.dart';
import '../cubit/talent_cubit.dart';

class TalentPage extends StatefulWidget {
  const TalentPage({super.key});

  @override
  State<TalentPage> createState() => _TalentPageState();
}

class _TalentPageState extends State<TalentPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Talent Search')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Search query (e.g. ai)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final q = _controller.text.trim();
                if (q.isNotEmpty) {
                  context.read<TalentCubit>().search(q);
                }
              },
              child: const Text('Search'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<TalentCubit, TalentState>(
                builder: (context, state) {
                  return switch (state) {
                    TalentInitial() => const SizedBox.shrink(),
                    TalentLoading() =>
                      const Center(child: CircularProgressIndicator()),
                    TalentLoaded(:final result) => ListView.builder(
                        itemCount: result.data.length,
                        itemBuilder: (_, i) => _TalentTile(result.data[i]),
                      ),
                    TalentError(:final message) => Text(
                        'Error: $message',
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error),
                      ),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TalentTile extends StatelessWidget {
  const _TalentTile(this.talent);
  final Talent talent;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: talent.profilePicture.isNotEmpty
            ? CircleAvatar(
                backgroundImage: NetworkImage(talent.profilePicture),
              )
            : const CircleAvatar(child: Icon(Icons.person)),
        title: Text('${talent.firstName} ${talent.lastName}'),
        subtitle: Text(talent.primarySkills.join(', ')),
        trailing: talent.isPremium
            ? const Icon(Icons.star, color: Colors.amber)
            : null,
      ),
    );
  }
}

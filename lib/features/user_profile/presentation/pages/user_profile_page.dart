import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/user_profile_cubit.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<UserProfileCubit>().fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
          return switch (state) {
            UserProfileInitial() =>
              const Center(child: CircularProgressIndicator()),
            UserProfileLoading() =>
              const Center(child: CircularProgressIndicator()),
            UserProfileError(:final message) => Center(
                child: Text(
                  'Error: $message',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.error),
                ),
              ),
            UserProfileLoaded(:final result) => SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (result.data.profilePictureUrl.isNotEmpty)
                      Center(
                        child: CircleAvatar(
                          radius: 48,
                          backgroundImage:
                              NetworkImage(result.data.profilePictureUrl),
                        ),
                      ),
                    const SizedBox(height: 16),
                    Text(
                      '${result.data.firstName} ${result.data.lastName}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text('@${result.data.profileUsername}'),
                    const Divider(height: 24),
                    _Row('Email', result.data.email),
                    _Row('Phone', result.data.phoneNumber),
                    _Row('Role', result.data.userRole),
                    _Row('Active role', result.data.activeRole),
                    _Row('DOB', result.data.dob),
                    _Row('Gender', result.data.gender),
                    _Row('Email verified',
                        result.data.isEmailVerified.toString()),
                    _Row('Mobile verified',
                        result.data.isMobileVerified.toString()),
                    _Row('Talent', result.data.isTalent.toString()),
                    _Row('Talent verified',
                        result.data.isTalentVerified.toString()),
                    _Row('Business', result.data.isBusiness.toString()),
                    _Row('Secondary roles',
                        result.data.secondaryRoles.join(', ')),
                  ],
                ),
              ),
          };
        },
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(label,
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_pro/features/talent/data/datasources/talent_remote_data_source.dart';
import 'package:graphql_pro/features/talent/data/repositories/talent_repository_impl.dart';
import 'package:graphql_pro/features/talent/domain/usecases/search_talent.dart';
import 'package:graphql_pro/features/talent/presentation/cubit/talent_cubit.dart';
import 'package:graphql_pro/features/user_profile/data/datasources/user_profile_remote_data_source.dart';
import 'package:graphql_pro/features/user_profile/data/repositories/user_profile_repository_impl.dart';
import 'package:graphql_pro/features/user_profile/domain/usecases/get_user_profile.dart';
import 'package:graphql_pro/features/user_profile/presentation/cubit/user_profile_cubit.dart';
import 'package:graphql_pro/features/user_profile/presentation/pages/user_profile_page.dart';

import 'core/config/api_config.dart';
import 'core/graphql/auth_link.dart';
import 'core/graphql/client.dart';

void main() {
  final tokenStorage = ConstTokenStorage(ApiConfig.authToken);
  final client = createClient(tokens: tokenStorage);

  final talentDataSource = TalentRemoteDataSourceImpl(client);
  final talentRepository = TalentRepositoryImpl(talentDataSource);
  final searchTalent = SearchTalent(talentRepository);

  final profileDataSource = UserProfileRemoteDataSourceImpl(client);
  final profileRepository = UserProfileRepositoryImpl(profileDataSource);
  final getUserProfile = GetUserProfile(profileRepository);

  runApp(MyApp(searchTalent: searchTalent, getUserProfile: getUserProfile));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.searchTalent,
    required this.getUserProfile,
  });
  final SearchTalent searchTalent;
  final GetUserProfile getUserProfile;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toskie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => TalentCubit(searchTalent)),
          BlocProvider(create: (_) => UserProfileCubit(getUserProfile)),
        ],
        child: const UserProfilePage(),
      ),
    );
  }
}

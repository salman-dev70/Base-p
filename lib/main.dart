import 'package:base_project_with_bloc/common/routes/app_routes.dart';
import 'package:base_project_with_bloc/common/routes/routes_name.dart';
import 'package:base_project_with_bloc/features/home/bloc/home_bloc.dart';
import 'package:base_project_with_bloc/features/home/bloc/home_event.dart';
import 'package:base_project_with_bloc/features/home/repository/home_repository.dart';
import 'package:base_project_with_bloc/network/data%20manager/data_manger.dart';
import 'package:base_project_with_bloc/network/service/local_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final localApiClient = LocalApiClient();
  final dataManager = DataManger(localApiClient);
  final homeRepository = HomeRepository(dataManager);

  runApp(MyApp(homeRepository: homeRepository));
}

class MyApp extends StatelessWidget {
  final HomeRepository homeRepository;

  const MyApp({super.key, required this.homeRepository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeBloc(homeRepository)..add(LoadAllDataEvent()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'E-Commerce App',
        initialRoute: AppRoutes.home,
        routes: AppPages.routes,
        theme: ThemeData(primarySwatch: Colors.deepPurple),
      ),
    );
  }
}

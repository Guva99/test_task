import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testov/feature/home_page/ui/bloc/home_bloc.dart';
import 'package:testov/feature/home_page/ui/page/home_page.dart';
import 'package:testov/feature/domain/use_case/usecase.dart';
import 'package:testov/feature/data/repositories/flats_local_repository.dart';
import 'package:testov/feature/data/datasources/local/flats_local_data_source_impl.dart';

void main()  async {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => HomeBloc(
          HomeUseCase(
            flatsRepository: FlatsLocalRepository(
              localDataSource: const FlatsLocalDataSourceImpl(),
            ),
          ),
        ),
        child: const HomePage(),
      ),
    );
  }
}

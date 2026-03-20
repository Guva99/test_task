import 'package:flutter/material.dart';
import 'package:testov/feature/home_page/ui/bloc/home_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(GetDataEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoadingState) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is HomeSuccessState) {
          return Padding(
            padding: const EdgeInsets.only(top: 28.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 40),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () {
                          context
                              .read<HomeBloc>()
                              .add(SortDataByPriceEvent(descending: false));
                        },
                        icon: Icon(Icons.sort_rounded)),
                    SizedBox(width: 10),
                    IconButton(
                        onPressed: () {
                          context
                              .read<HomeBloc>()
                              .add(SortDataByPriceEvent(descending: true));
                        },
                        icon: Icon(Icons.filter_list_rounded)),
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.flatEntity.length,
                    itemBuilder: (ctx, index) {
                      final data = state.flatEntity[index];
                      return ListTile(
                        title: Row(
                          children: [
                            CircleAvatar(
                              child: CachedNetworkImage(
                                imageUrl: data.image,
                                fit: BoxFit.fill,
                                placeholder: (context, url) => Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                errorWidget: (context, url, error) => Center(
                                  child: Icon(Icons.photo_camera_back_rounded),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(data.city)
                          ],
                        ),
                        trailing: Text('${data.price.toString()} RUB'),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    ));
  }
}

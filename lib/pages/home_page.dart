import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../routes.dart';
import '../models/cinema.dart';
import 'detail_page.dart';
import 'home/bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _buildCard(BuildContext context, Cinema cinema) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.movie),
        title: Text(cinema.name),
        subtitle: Text(cinema.description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                name: cinema.name,
                description: cinema.description,
                image: cinema.image,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double platformPadding =
    (kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux)
        ? 50
        : 20;

    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ОНЛАЙН-КИНОТЕАТРЫ',
          style: TextStyle(
            fontFamily: 'Excalifont',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightGreenAccent,
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeInitial || state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is HomeError) {
            return Center(
              child: Text(state.message),
            );
          }

          if (state is HomeLoaded) {
            final cinemas = state.cinemas;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(height: platformPadding),
                  const Text(
                    'Онлайн-кинотеатр',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: platformPadding),
                  const Text(
                    'Сервисы для просмотра фильмов и сериалов',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: platformPadding),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: cinemas.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              cinemas[index].image,
                              width: 150,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: platformPadding),
                  Expanded(
                    child: width > 600
                        ? GridView.builder(
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 80,
                      ),
                      itemCount: cinemas.length,
                      itemBuilder: (context, index) {
                        return _buildCard(
                          context,
                          cinemas[index],
                        );
                      },
                    )
                        : ListView.builder(
                      itemCount: cinemas.length,
                      itemBuilder: (context, index) {
                        return _buildCard(
                          context,
                          cinemas[index],
                        );
                      },
                    ),
                  ),
                  SizedBox(height: platformPadding),
                  Row(
                    children: [
                      SizedBox(
                        width: 57,
                        height: 57,
                        child: Image.asset(
                          'assets/me.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        child: Text(
                          'Ангаткин Александр Денисович ИКБО-60-23',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.lightGreenAccent.shade100,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.pushNamed(context, Routes.profile);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

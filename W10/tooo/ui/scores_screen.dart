import 'package:flutter/material.dart';
import 'package:test_smt/CODE/tooo/data/repositories/scores_repository.dart';
import 'package:test_smt/CODE/tooo/data/services/auth_service.dart';

import '../model/score.dart';

class ScoresScreen extends StatefulWidget {
  ScoresScreen({super.key, required this.global});
  AuthenticationService global;

  @override
  State<ScoresScreen> createState() => _ScoresScreenState();
}

enum AsyncState { loading, succesful, error }

class _ScoresScreenState extends State<ScoresScreen> {
  List<Score>? scores = [];
  String? error;
  ScoresRepository scorerepository = ScoresRepository.instance;
  AsyncState asyncState = AsyncState.loading;

  @override
  void initState() {
    super.initState();

    fetchSCores();
  }

  void fetchSCores() async {
    // Ask the ScoresRepository instance to fetch the scores
    asyncState = AsyncState.loading;

    // if succes, update the scores list and refresh
    try {
      scores = await scorerepository.getSCores();
      setState(() {
        asyncState = AsyncState.succesful;
      });
    } catch (e) {
      setState(() {
        asyncState = AsyncState.error;
      });
      
    }
    // If failure, update the error and refresh
  }

  String? get userName {
    // Ask the AuthenticationService instance the current user nale (if any)

    return widget.global.session!.user.name;
  }

  Widget get content {
    // If scores list => dispaly the list using the ScoreTile
    switch (asyncState) {
      case AsyncState.loading:
        return Center(child: CircularProgressIndicator());
      case AsyncState.succesful:
        return ListView.builder(
          itemBuilder: (context, index) => ScoreTile(score: scores![index]),
          itemCount: scores!.length,
        );
      case AsyncState.error:
        return Center(child: Text("no wifi"));
    }

    // if error, dispaly the erro in red, centered

    // otherwise, we disaply the  CircularProgressIndicator
    return CircularProgressIndicator();
  }

  String get welcomeLabel => "Welcome ${userName != null ? userName! : ""} !";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(welcomeLabel)),
      body: content,
    );
  }
}

class ScoreTile extends StatelessWidget {
  const ScoreTile({super.key, required this.score});

  final Score score;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        title: Text(score.title),
        trailing: Text(score.value.toString()),
      ),
    );
  }
}

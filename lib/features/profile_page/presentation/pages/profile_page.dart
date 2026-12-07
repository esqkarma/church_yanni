
import 'package:church_user/shared/language_bloc/bloc/language_bloc.dart';
import 'package:church_user/shared/language_bloc/bloc/language_event.dart';
import 'package:church_user/shared/language_bloc/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        return Scaffold(body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: (){
              context.read<LanguageBloc>().add(ChangeLanguageEvent(languageCode: state.locale.toString() == 'en'?'ml':'en'));
            }, icon: Icon(Icons.language_outlined))
          ],
        ));
      },
    );
  }
}
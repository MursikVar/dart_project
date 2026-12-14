import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/module/authentication/login/bloc/login_cubit.dart';
import 'package:test2/module/authentication/login/bloc/login_state.dart';
import 'package:test2/module/authentication/login/repositories/login_api.dart';
import 'package:test2/module/authentication/login/widgets/login_form.dart';
import 'package:test2/module/home/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      ///create вызывается один раз, когда виджет вставляется в дерево. Аргумент context – контекст,
      /// в котором создаётся провайдер. Внутри мы передаём AuthRepository() (который, в свою очередь, использует DioClient).
      create: (context) => LoginCubit(LoginRepository()),

      ///Это комбинированный виджет, который подписывается на изменения состояния Cubit’а и предоставляет два отдельных колбэка:
      child: BlocConsumer<LoginCubit, LoginState>(
        ///state.whenOrNull
        ///Это метод, сгенерированный freezed. Он позволяет выборочно обработать некоторые варианты состояния, игнорируя остальные.
        ///В отличие от обычного when, где нужно обработать все возможные варианты, whenOrNull принимает
        ///именованные параметры для тех вариантов, которые нас интересуют. Остальные игнорируются.
        ///Здесь мы заботимся только о success и failure. Состояния initial и loading не вызывают никаких побочных действий.
        listener: (context, state) {
          state.whenOrNull(
            ///в случае успеха:
            ///Затем выполняем навигацию на главный экран: Navigator.pushReplacement.
            /// Это заменяет текущий экран (LoginScreen) на MainScreen, так что пользователь не сможет вернуться назад кнопкой «Назад».
            /// Это стандартное поведение после логина
            succes: (response) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );
            },

            ///в случае ошибки:
            ///Показываем SnackBar с текстом ошибки (красный фон).
            ///ScaffoldMessenger.of(context) ищет ближайший Scaffold, чтобы показать сообщение.
            failure: (error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(error),
                  backgroundColor: Colors.deepOrangeAccent,
                ),
              );
            },
          );
        },

        ///freezed генерирует для каждого варианта отдельный класс (например, _$Initial, _$Loading и т.д.),
        ///но также создаёт «типы» (alias) LoginStateInitial, LoginStateLoading и т.д.
        /// Это позволяет использовать is для проверки конкретного варианта.

        ///Когда состояние – loading, мы показываем CircularProgressIndicator вместо кнопки.
        /// Это блокирует повторные нажатия и даёт обратную связь пользователю.

        ///В else – обычная кнопка
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: CircularProgressIndicator()),
            orElse: () => LoginForm(),
          );
        },
      ),
    );
  }
}

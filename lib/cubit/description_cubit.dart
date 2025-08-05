import 'package:flutter_bloc/flutter_bloc.dart';

class DescriptionCubit extends Cubit<int> {
  DescriptionCubit() : super(0);

  void updateLength(String text) => emit(text.length);
}

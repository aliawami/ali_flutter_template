import 'app_failure.dart';

abstract interface class FailureMapper {
  AppFailure map(Object error);
}

import 'package:agenda/domain/notifications/auto_start_service.dart';

/// An [AutoStartService] with a fixed answer that counts the page openings.
class FakeAutoStartService implements AutoStartService {
  FakeAutoStartService({this.managed = true});

  final bool managed;
  int opened = 0;

  @override
  Future<bool> isManaged() async => managed;

  @override
  Future<bool> openSettings() async {
    opened++;
    return true;
  }
}

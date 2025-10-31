import 'package:dev_essentials/dev_essentials.dart';

import '../../../core/utils/env_config.dart';

class AuthRepo {
  AuthRepo();

  DevEssentialNetworkClient? _cachedClient;

  DevEssentialNetworkClient get _client {
    _cachedClient ??= DevEssentialNetworkClient(
      baseUrl: EnvConfig.baseUrl,
      globalHeaders: {'authtoken': EnvConfig.authToken},
    );
    return _cachedClient!;
  }

  Future<DevEssentialNetworkDataRespone> registerDevice(
    Map<String, dynamic> deviceData,
  ) async {
    DevEssentialNetworkDataRespone response = await _client.post(
      url: '',
      data: deviceData,
    );
    if (response.isSuccess) {
      return Future.value(response);
    } else {
      return Future.error(response.error ?? 'Something Went Wrong');
    }
  }
}

abstract class AapiConsumer {
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters});
  Future<dynamic> post(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
  });
  Future<dynamic> put(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
  });
  Future<dynamic> delete(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
  });

  Future<dynamic> patch(
    String path, {
    data,
    Map<String, dynamic>? queryParameters,
  });
}

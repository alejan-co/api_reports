import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

Response _holaHandler(Request request) {
  return Response.ok('hola Mundo',
      headers: {'content-type': 'text/plain; charset=utf-8'});
}

void main(List<String> args) async {
  final handler =
      Pipeline().addMiddleware(logRequests()).addHandler((Request request) {
    if (request.method == 'GET' && request.requestedUri.path == '/') {
      return _holaHandler(request);
    }
    return Response.notFound('Not Found');
  });

  final portEnv = Platform.environment['PORT'];
  final port = portEnv == null ? 8080 : int.tryParse(portEnv) ?? 8080;
  final server = await io.serve(handler, InternetAddress.anyIPv4, port);
  print('Servidor escuchando en http://${server.address.host}:${server.port}/');
}

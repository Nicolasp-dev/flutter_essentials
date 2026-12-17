class PicsumImages {
  static const _baseUrl = 'https://picsum.photos';

  static String byId(int id, {required int width, required int height}) {
    return '$_baseUrl/id/$id/$width/$height';
  }
}

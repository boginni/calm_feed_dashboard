import '../../../domain/dto/entities/relay_server_entity.dart';
import 'firestore_document_model.dart';
import 'map_reading_format.dart';

/// `relays/{id}`: added by admins, with a name and an address. The relay never writes here.
class RelayServerModel {
  const RelayServerModel(this.document, {this.pointedUrl = ''});

  final FirestoreDocumentModel document;

  /// Where `config/relay` sends users.
  final String pointedUrl;

  RelayServerEntity toEntity() {
    final fields = MapReadingFormat(document.data);
    final url = fields.text('url');

    return RelayServerEntity(
      id: document.id,
      name: fields.text('name'),
      url: url,
      isPointedTo: url.isNotEmpty && trimmedOf(url) == trimmedOf(pointedUrl),
    );
  }

  static Map<String, Object?> fieldsOf(RelayServerEntity relay) {
    return {'name': relay.name, 'url': trimmedOf(relay.url)};
  }

  /// The one users are pointed to first, then by name.
  static List<RelayServerEntity> pointedFirst(List<RelayServerEntity> relays) {
    return [...relays]..sort((firstRelay, secondRelay) {
      if (firstRelay.isPointedTo != secondRelay.isPointedTo) {
        return firstRelay.isPointedTo ? -1 : 1;
      }

      return firstRelay.name.compareTo(secondRelay.name);
    });
  }

  /// Without the trailing slashes, as the extension compares addresses.
  static String trimmedOf(String url) {
    return url.replaceAll(RegExp(r'/+$'), '');
  }
}

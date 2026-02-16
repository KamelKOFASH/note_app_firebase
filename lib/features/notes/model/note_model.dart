/// Note Model
///
/// Represents a single note in the application.
///
/// Fields:
/// - id: Unique identifier for the note
/// - title: Note title
/// - content: Note content/body
/// - createdAt: Timestamp when the note was created
///
/// TODO FOR STUDENTS:
/// When implementing Firebase Firestore integration:
/// 1. Add fromFirestore factory method to convert Firestore document to Note
/// 2. Add toFirestore method to convert Note to Map for Firestore storage
/// 3. Consider adding userId field to associate notes with users
/// 4. Consider adding updatedAt field to track modifications
class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });

  /// Factory method to create dummy notes for UI demonstration
  ///
  /// TODO FOR STUDENTS:
  /// Replace this with a fromFirestore factory method:
  ///
  /// factory Note.fromFirestore(DocumentSnapshot doc) {
  ///   final data = doc.data() as `Map<String, dynamic>`;
  ///   return Note(
  ///     id: doc.id,
  ///     title: data['title'] ?? '',
  ///     content: data['content'] ?? '',
  ///     createdAt: (data['createdAt'] as Timestamp).toDate(),
  ///   );
  /// }
  static Note dummy(int index) {
    return Note(
      id: 'note_$index',
      title: 'Sample Note ${index + 1}',
      content:
          'This is a sample note content. Students will replace this with real Firestore data. '
          'The content can be much longer and contain multiple lines of text.',
      createdAt: DateTime.now().subtract(Duration(days: index)),
    );
  }

  /// TODO FOR STUDENTS:
  /// Add a method to convert Note to Map for Firestore storage:
  ///
  /// `Map<String, dynamic>` toFirestore() {
  ///   return {
  ///     'title': title,
  ///     'content': content,
  ///     'createdAt': Timestamp.fromDate(createdAt),
  ///     // 'userId': 'add user ID here from Firebase Auth',
  ///   };
  /// }
}

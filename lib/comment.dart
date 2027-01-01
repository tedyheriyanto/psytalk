import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test/utils/variables.dart';
import 'package:timeago/timeago.dart' as tAgo;

class Comment extends StatefulWidget {
  final String id;
  const Comment(this.id, {Key? key}) : super(key: key);

  @override
  _CommentState createState() => _CommentState();
}

class _CommentState extends State<Comment> {
  String? uid;
  bool sending = false;
  final TextEditingController commentcontroller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser?.uid;
  }

  @override
  void dispose() {
    commentcontroller.dispose();
    super.dispose();
  }

  Future<void> publishcomment() async {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) return;

    setState(() {
      sending = true;
    });

    try {
      DocumentSnapshot userdoc =
          await usercollection.doc(firebaseUser.uid).get();
      final userData = userdoc.data() as Map<String, dynamic>?;

      String username =
          userData?['username'] ?? firebaseUser.displayName ?? 'Anonim';
      String profilepic = userData?['profilepic'] ?? '';

      DocumentReference commentRef =
          tweetcollection.doc(widget.id).collection('comments').doc();

      await commentRef.set({
        'username': username,
        'uid': firebaseUser.uid,
        'profilepic': profilepic,
        'comment': commentcontroller.text.trim(),
        'likes': [],
        'time': Timestamp.now(),
        'id': commentRef.id,
      });

      commentcontroller.clear();
      if (mounted) {
        FocusScope.of(context).unfocus();
      }

      DocumentSnapshot doc = await tweetcollection.doc(widget.id).get();
      if (doc.exists) {
        final tweetData = doc.data() as Map<String, dynamic>?;
        int currentCount = (tweetData?['commentcount'] as num?)?.toInt() ?? 0;

        await tweetcollection
            .doc(widget.id)
            .update({'commentcount': currentCount + 1});
      }
    } catch (e) {
      debugPrint("ERROR POST COMMENT: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal mengirim komentar: $e"),
            backgroundColor: Colors.red[400],
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          sending = false;
        });
      }
    }
  }

  Future<void> likecomment(String id) async {
    if (uid == null) return;

    DocumentSnapshot doc = await tweetcollection
        .doc(widget.id)
        .collection('comments')
        .doc(id)
        .get();

    final commentData = doc.data() as Map<String, dynamic>?;
    final List likes = (commentData?['likes'] as List?) ?? [];

    if (likes.contains(uid)) {
      await tweetcollection
          .doc(widget.id)
          .collection('comments')
          .doc(id)
          .update({
        'likes': FieldValue.arrayRemove([uid])
      });
    } else {
      await tweetcollection
          .doc(widget.id)
          .collection('comments')
          .doc(id)
          .update({
        'likes': FieldValue.arrayUnion([uid])
      });
    }
  }

  void submit() {
    if (commentcontroller.text.trim().isEmpty) return;
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      publishcomment();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF557A8C),
        foregroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Komentar',
          style: TextStyle(
            fontFamily: 'Roboto',
            fontSize: 19,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // Daftar Komentar
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: tweetcollection
                      .doc(widget.id)
                      .collection('comments')
                      .snapshots(),
                  builder: (BuildContext context,
                      AsyncSnapshot<QuerySnapshot> snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Terjadi kesalahan: ${snapshot.error}',
                          style: TextStyle(color: Colors.blueGrey[700]),
                        ),
                      );
                    }
                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF557A8C),
                        ),
                      );
                    }

                    final docs = snapshot.data!.docs.toList();
                    docs.sort((a, b) {
                      final dataA = a.data() as Map<String, dynamic>;
                      final dataB = b.data() as Map<String, dynamic>;
                      final timeA = dataA['time'] as Timestamp?;
                      final timeB = dataB['time'] as Timestamp?;
                      if (timeA == null && timeB == null) return 0;
                      if (timeA == null) return 1;
                      if (timeB == null) return -1;
                      return timeA.compareTo(timeB);
                    });

                    if (docs.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chat_outlined,
                              size: 58,
                              color: Colors.blueGrey[300],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Belum ada komentar',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.blueGrey[600],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Berikan dukungan atau tanggapan pertamamu!',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blueGrey[400],
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      itemCount: docs.length,
                      itemBuilder: (BuildContext context, int index) {
                        final commentData =
                            docs[index].data() as Map<String, dynamic>;
                        final List likes =
                            (commentData['likes'] as List?) ?? [];
                        final bool isLiked = uid != null && likes.contains(uid);
                        final String commentId =
                            commentData['id']?.toString() ?? docs[index].id;
                        final String profilepic =
                            commentData['profilepic']?.toString() ?? '';
                        final String username =
                            commentData['username']?.toString() ?? 'Anonim';
                        final String commentText =
                            commentData['comment']?.toString() ?? '';
                        final String timeText = commentData['time'] != null
                            ? tAgo
                                .format(
                                    (commentData['time'] as Timestamp).toDate())
                                .toString()
                            : '';

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFF557A8C).withOpacity(0.06),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Avatar Pengguna
                              CircleAvatar(
                                radius: 19,
                                backgroundColor: const Color(0xFFE3EEF2),
                                backgroundImage: profilepic.isNotEmpty
                                    ? NetworkImage(profilepic)
                                    : null,
                                child: profilepic.isEmpty
                                    ? const Icon(
                                        Icons.person_rounded,
                                        color: Color(0xFF557A8C),
                                        size: 20,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
// Isi Komentar & Info Waktu
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            username,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontFamily: 'Roboto',
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF263238),
                                            ),
                                          ),
                                        ),
                                        if (timeText.isNotEmpty) ...[
                                          const SizedBox(width: 8),
                                          Text(
                                            timeText,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.blueGrey[400],
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      commentText,
                                      style: const TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.5,
                                        color: Color(0xFF455A64),
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
// Tombol Like Pil
                                    InkWell(
                                      onTap: () => likecomment(commentId),
                                      borderRadius: BorderRadius.circular(20),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isLiked
                                              ? Colors.red.withOpacity(0.08)
                                              : Colors.grey.shade100,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              isLiked
                                                  ? Icons.favorite_rounded
                                                  : Icons
                                                      .favorite_border_rounded,
                                              size: 16,
                                              color: isLiked
                                                  ? Colors.red[400]
                                                  : Colors.blueGrey[400],
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              '${likes.length}',
                                              style: TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w600,
                                                color: isLiked
                                                    ? Colors.red[400]
                                                    : Colors.blueGrey[500],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
// Bilah Input Komentar di Bagian Bawah
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2F6F8),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: TextFormField(
                              controller: commentcontroller,
                              minLines: 1,
                              maxLines: 4,
                              textCapitalization: TextCapitalization.sentences,
                              style: const TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 14.5,
                                color: Color(0xFF263238),
                              ),
                              decoration: InputDecoration(
                                hintText: "Tulis komentar dukunganmu...",
                                hintStyle: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 14,
                                  color: Colors.blueGrey[400],
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Material(
                          color: const Color(0xFF6CB28E),
                          shape: const CircleBorder(),
                          elevation: 1,
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: sending ? null : submit,
                            child: Container(
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              child: sending
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2.2,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.send_rounded,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

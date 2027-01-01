import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttericon/font_awesome5_icons.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as tAgo;
import 'package:test/addpost.dart';
import 'package:test/comment.dart';
import 'package:test/editpost.dart';
import 'package:test/utils/variables.dart';

class TweetsPage extends StatefulWidget {
  const TweetsPage({Key? key}) : super(key: key);

  @override
  _TweetsPageState createState() => _TweetsPageState();
}

class _TweetsPageState extends State<TweetsPage> {
  final Stream<QuerySnapshot> _tweetStream = tweetcollection.snapshots();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6F8),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF557A8C),
        foregroundColor: Colors.white,
        elevation: 3,
        icon: const Icon(Icons.edit_note_rounded, size: 24),
        label: const Text(
          'Tulis Cerita',
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddTweet()),
          );
          if (mounted) {
            setState(() {});
          }
        },
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF557A8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.forum_rounded, size: 22),
            SizedBox(width: 8),
            Text(
              'Room Chat',
              style: TextStyle(
                fontFamily: "Roboto",
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _tweetStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Terjadi kesalahan: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.blueGrey[700]),
                ),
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

          // Mengurutkan postingan terbaru di urutan paling atas
          final docs = snapshot.data!.docs.toList();
          docs.sort((a, b) {
            final dataA = a.data() as Map<String, dynamic>;
            final dataB = b.data() as Map<String, dynamic>;
            final timeA = dataA['time'] as Timestamp?;
            final timeB = dataB['time'] as Timestamp?;
            if (timeA == null && timeB == null) return 0;
            if (timeA == null) return 1;
            if (timeB == null) return -1;
            return timeB.compareTo(timeA);
          });

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 64,
                    color: Colors.blueGrey[300],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada cerita di Room Chat',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueGrey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Jadilah yang pertama membagikan ceritamu!',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blueGrey[400],
                    ),
                  ),
                ],
              ),
            );
          }

          return ItemPost(
            key: ValueKey(docs.length),
            listPost: docs,
          );
        },
      ),
    );
  }
}

class ItemPost extends StatefulWidget {
  final List<DocumentSnapshot> listPost;

  const ItemPost({Key? key, required this.listPost}) : super(key: key);

  @override
  _ItemPostState createState() => _ItemPostState();
}

class _ItemPostState extends State<ItemPost> {
  String? uid;

  @override
  void initState() {
    super.initState();
    getcurrentuseruid();
  }

  void getcurrentuseruid() {
    var firebaseuser = FirebaseAuth.instance.currentUser;
    if (firebaseuser != null) {
      setState(() {
        uid = firebaseuser.uid;
      });
    }
  }

  void deletetweets(DocumentReference index) {
    FirebaseFirestore.instance.runTransaction((Transaction tr) async {
      DocumentSnapshot snapshot = await tr.get(index);
      tr.delete(snapshot.reference);
    });
  }

  Future<void> warning(DocumentReference index) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(
                    "assets/images/warning.png",
                    height: 48,
                    width: 48,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Hapus Postingan Ini?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF263238),
                    fontFamily: 'Roboto',
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Postingan yang dihapus tidak dapat dikembalikan lagi.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blueGrey[500],
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF5A93AD),
                          side: const BorderSide(color: Color(0xFF5A93AD)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Batal',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[400],
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          deletetweets(index);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Postingan berhasil dihapus'),
                              backgroundColor: const Color(0xFF557A8C),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Hapus',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 88),
      itemCount: widget.listPost.length,
      itemBuilder: (BuildContext context, int index) {
        final data = widget.listPost[index].data() as Map<String, dynamic>;
        String profilepic = data["profilepic"]?.toString() ?? '';
        String username = data["username"]?.toString() ?? 'Pengguna';
        String uids = data["uid"]?.toString() ?? '';
        String time = data["time"] != null
            ? tAgo.format((data["time"] as Timestamp).toDate()).toString()
            : '';
        String title = data["title"]?.toString() ?? '';
        String tweet = data["tweet"]?.toString() ?? '';
        String id = data["id"]?.toString() ?? '';
        String commentcount = data["commentcount"]?.toString() ?? '0';
        final isOwner = uids == uid;
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF557A8C).withOpacity(0.08),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Comment(id),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
// Header: Foto Profil, Username, Waktu & Menu Opsi
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF557A8C).withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 21,
                            backgroundColor: const Color(0xFFE3EEF2),
                            backgroundImage: profilepic.isNotEmpty
                                ? NetworkImage(profilepic)
                                : null,
                            child: profilepic.isEmpty
                                ? const Icon(
                                    Icons.person_rounded,
                                    color: Color(0xFF557A8C),
                                    size: 22,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                username,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF263238),
                                ),
                              ),
                              if (time.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      size: 12,
                                      color: Colors.blueGrey[300],
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      time,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.blueGrey[400],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (isOwner)
                          PopupMenuButton(
                            icon: Icon(
                              Icons.more_vert_rounded,
                              color: Colors.blueGrey[400],
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            onSelected: (value) {
                              if (value == 'edit') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditPost(
                                      index: widget.listPost[index].reference,
                                      tweet: tweet,
                                      title: title,
                                    ),
                                  ),
                                );
                              } else if (value == 'delete') {
                                warning(widget.listPost[index].reference);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'edit',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.edit_outlined,
                                      color: Color(0xFF6CB28E),
                                      size: 20,
                                    ),
                                    SizedBox(width: 10),
                                    Text('Edit Postingan'),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_outline_rounded,
                                      color: Colors.red[400],
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'Hapus',
                                      style: TextStyle(color: Colors.red[400]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
// Judul Postingan
                    if (title.isNotEmpty) ...[
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF557A8C),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
// Isi Postingan
                    Text(
                      tweet,
                      style: const TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 15,
                        color: Color(0xFF455A64),
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Divider(height: 1, color: Colors.grey.shade200),
                    const SizedBox(height: 10),
// Footer: Tombol Komentar Pil Modern
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF557A8C).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                FontAwesome5.comment_dots,
                                size: 15,
                                color: Color(0xFF557A8C),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '$commentcount Komentar',
                                style: const TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF557A8C),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

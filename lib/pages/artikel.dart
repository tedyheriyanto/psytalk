import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Artikel extends StatefulWidget {
  const Artikel({Key? key}) : super(key: key);

  @override
  _ArtikelState createState() => _ArtikelState();
}

class _ArtikelState extends State<Artikel> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 5,
        centerTitle: true,
        title: const Text(
          'Article',
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontSize: 20,
              fontWeight: FontWeight.w500),
        ),
        shadowColor: Colors.blueGrey,
        backgroundColor: const Color(0xFF557A8C),
      ),
      body: const ListPage(),
    );
  }
}

class ListPage extends StatefulWidget {
  const ListPage({Key? key}) : super(key: key);

  @override
  _ListPageState createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  late Future<List<QueryDocumentSnapshot>> _data;

  Future<List<QueryDocumentSnapshot>> getPosts() async {
    var firestore = FirebaseFirestore.instance;
    QuerySnapshot qn = await firestore.collection("artikel").get();
    return qn.docs;
  }

  void navigateToDetail(DocumentSnapshot post) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailPage(post: post)),
    );
  }

  @override
  void initState() {
    super.initState();
    _data = getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<QueryDocumentSnapshot>>(
      future: _data,
      builder: (_, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Text("Loading..."),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text("Terjadi kesalahan: ${snapshot.error}"),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text("Belum ada artikel."),
          );
        } else {
          final posts = snapshot.data!;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (_, index) {
              final data = posts[index].data() as Map<String, dynamic>;
              return InkWell(
                onTap: () => navigateToDetail(posts[index]),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width / 1.3,
                          height: 75,
                          margin: const EdgeInsets.only(top: 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                color: Colors.white,
                                height: 55,
                                width: MediaQuery.of(context).size.width / 1.3,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    right: 20,
                                    left: 20,
                                  ),
                                  child: Center(
                                    child: Text(
                                      data["judul"]?.toString() ?? '',
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Roboto',
                                          fontSize: 16),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                color: Colors.white,
                                height: 20,
                                width: MediaQuery.of(context).size.width / 1.3,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 20,
                                      ),
                                      child: Text(
                                        data["penulis"]?.toString() ?? '',
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          color: Color(0XFF455A64),
                                          fontFamily: 'Roboto',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    const Text(
                                      ' via Psytalk',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        color: Color(0XFF455A64),
                                        fontFamily: 'Roboto',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width / 5,
                          height: 75,
                          margin: const EdgeInsets.only(right: 10, top: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: NetworkImage(
                                data["link"]?.toString() ?? '',
                              ),
                              alignment: Alignment.bottomCenter,
                            ),
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      thickness: 0.8,
                      color: Colors.grey,
                      indent: 20,
                      endIndent: 15,
                    )
                  ],
                ),
              );
            },
          );
        }
      },
    );
  }
}

class DetailPage extends StatefulWidget {
  final DocumentSnapshot post;

  const DetailPage({Key? key, required this.post}) : super(key: key);

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final data = widget.post.data() as Map<String, dynamic>;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0XFF6CB28E),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: <Widget>[
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: MediaQuery.of(context).size.width,
              child: ListTile(
                title: Text(
                  data["judul"]?.toString() ?? '',
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 23,
                      color: Color(0xFF37474F)),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        '${data["penulis"] ?? ''} via Psytalk',
                        style: const TextStyle(
                          color: Color(0XFF455A64),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        data["tanggal"]?.toString() ?? '',
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: Color(0XFF455A64),
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 95),
              child: Center(
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.fitHeight,
                      image: NetworkImage(
                        data["link"]?.toString() ?? '',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 300),
                child: Text(data["sumber"]?.toString() ?? ''),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 150, bottom: 40),
              child: Container(
                padding: const EdgeInsets.only(top: 200, left: 15, right: 15),
                child: Text(
                  data["isi"]?.toString() ?? '',
                  textAlign: TextAlign.justify,
                  style: const TextStyle(height: 1.7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

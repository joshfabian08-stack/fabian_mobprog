import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final String name;
  final String date;
  final String image;
  final int likes;
  final String description;

  const DetailScreen({
    super.key,
    this.name = 'Victor Von Doom',
    this.date = 'October 10, 2023',
    this.image = 'lib/assets/images/doom.png',
    this.likes = 2000,
    this.description = 'Posted a photo',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likeCount;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likeCount = widget.likes;
  }

  String get imagePath {
    if (widget.name == 'Victor Von Doom') {
      return 'lib/assets/images/doom.png';
    }
    if (widget.name == 'Tony Stark') {
      return 'lib/assets/images/tony.png';
    }
    if (widget.name == 'Steve Rogers') {
      return 'lib/assets/images/steve.png';
    }
    return widget.image;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        automaticallyImplyLeading: false,
        toolbarHeight: 65,
        centerTitle: true,
        elevation: 2,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 30,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          widget.name,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 650,
            ),
            child: Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Large Post Picture
                  Image.asset(
                    imagePath,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 300,
                        color: Colors.grey.shade200,
                        child: Center(
                          child: Text(
                            'Image not found: $imagePath',
                            style: const TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  // Profile Picture and Username
                  ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: ClipOval(
                      child: Image.asset(
                        imagePath,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const CircleAvatar(
                            radius: 25,
                            child: Icon(Icons.person),
                          );
                        },
                      ),
                    ),
                    title: Text(
                      widget.name,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Text(
                          widget.date,
                          style: const TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.public,
                          size: 15,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.more_horiz,
                      color: Colors.black54,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      widget.description,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  // Like Counter
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 12,
                          backgroundColor: Color(0xFF1877F2),
                          child: Icon(
                            Icons.thumb_up,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$likeCount',
                          style: const TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  // Like, Comment and Share
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton.icon(
                        onPressed: toggleLike,
                        icon: Icon(
                          isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                          color: isLiked ? Colors.blue : Colors.black54,
                        ),
                        label: Text(
                          'Like',
                          style: TextStyle(
                            color: isLiked ? Colors.blue : Colors.black54,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.comment_outlined,
                          color: Colors.black54,
                        ),
                        label: const Text(
                          'Comment',
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.share_outlined,
                          color: Colors.black54,
                        ),
                        label: const Text(
                          'Share',
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

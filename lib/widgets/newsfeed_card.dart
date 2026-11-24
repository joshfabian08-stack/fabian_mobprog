import 'package:flutter/material.dart';
import '../constant.dart';

class NewsfeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard>
    with AutomaticKeepAliveClientMixin {
  bool isLiked = false;
  final List<String> comments = [];

  @override
  bool get wantKeepAlive => true;

  Future<void> addComment() async {
    String comment = '';

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Write a Comment',
          style: TextStyle(color: Colors.black),
        ),
        content: TextField(
          style: const TextStyle(color: Colors.black),
          onChanged: (value) {
            comment = value;
          },
          decoration: const InputDecoration(
            hintText: 'Enter your comment...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(
                dialogContext,
                comment.trim(),
              );
            },
            child: const Text('Post'),
          ),
        ],
      ),
    );

    if (!mounted) return;

    if (result != null && result.isNotEmpty) {
      setState(() {
        comments.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile picture and username
            Row(
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundColor: fbPrimary,
                  child: ClipOval(
                    child: Image.network(
                      'https://i.pravatar.cc/150?u=${Uri.encodeComponent(widget.userName)}',
                      width: 46,
                      height: 46,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) {
                        return const Icon(
                          Icons.person,
                          color: Colors.white,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        widget.date,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.more_horiz,
                  color: Colors.black,
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Post caption
            Text(
              widget.postContent,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 15),

            // Online post photo
            if (widget.imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.imagePath!,
                  width: double.infinity,
                  height: 280,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }

                    return const SizedBox(
                      height: 280,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stack) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      color: Colors.grey.shade200,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.broken_image,
                            size: 50,
                            color: Colors.black54,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Unable to load photo',
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 15),

            // Number of likes and comments
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  size: 18,
                  color: fbPrimary,
                ),
                const SizedBox(width: 6),
                Text(
                  '${widget.numOfLikes + (isLiked ? 1 : 0)} likes',
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                Text(
                  '${comments.length} comments',
                  style: const TextStyle(
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            const Divider(),

            // Like, Comment and Share buttons
            Wrap(
              alignment: WrapAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                  icon: Icon(
                    Icons.thumb_up,
                    color: isLiked ? fbPrimary : Colors.black,
                  ),
                  label: Text(
                    isLiked ? 'Liked' : 'Like',
                    style: TextStyle(
                      color: isLiked ? fbPrimary : Colors.black,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: addComment,
                  icon: const Icon(
                    Icons.comment_outlined,
                    color: Colors.black,
                  ),
                  label: const Text(
                    'Comment',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Share selected'),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.share,
                    color: Colors.black,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),

            // Display submitted comments
            for (final comment in comments)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      UserAccount.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      comment,
                      style: const TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

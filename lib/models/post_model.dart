class PostModel {
  final String caption;
  final String image;
  final String auther;
   int numoflikes;
  final List<Comment> commnets;

  PostModel(
      {required this.caption,
      required this.image,
      required this.auther,
      required this.numoflikes,
      required this.commnets});
}

class Comment {
  final String comment;
  final String auther;
  final String time;
  final String image;

  Comment({required this.comment, required this.auther, required this.time,required this.image});
}

List<PostModel> posts = [
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
        time: '1h',
        auther: 'ali',
        comment: 'up',
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
        time: '1h',
        auther: 'ali',
        comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        time: '1h',
        auther: 'ali',
        comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        time: '2h',
        auther: 'omar',
        comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '2h',
          auther: 'omar',
          comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '2h',
          auther: 'omar',
          comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '2h',
          auther: 'omar',
          comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '2h',
          auther: 'omar',
          comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
  PostModel(
    caption: 'phone losted at 2:30pm in cs lab',
    image: "assets/images/03POP0TjDjuXonJXI16Omn2-1.fit_lim.size_320x180.v1663720055.jpg",
    auther: 'john',
    numoflikes: 10,
    commnets: [
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
        image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp',
        time: '1h',
        auther: 'ali',
        comment: 'up',
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '1h',
          auther: 'ali',
          comment: 'up',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
      Comment(
          time: '2h',
          auther: 'omar',
          comment: 'yep, this phone is for me thank you',
          image: 'assets/images/360_F_302884605_actpipOdPOQHDTnFtp4zg4RtlWzhOASp.webp'
      ),
    ],
  ),
];

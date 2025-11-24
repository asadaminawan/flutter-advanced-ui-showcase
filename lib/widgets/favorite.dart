import 'package:flutter/material.dart';

class Favorite extends StatelessWidget {
  const Favorite({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10.0, top: 8.0, right: 5.0),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10.0, left: 8.0, right: 8.0),
            padding: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey,
              border: Border.all(
                color: Colors.blue,
                style: BorderStyle.solid,
                width: 2.0,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.favorite, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  'Favorite Images',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8.0,
              ),
              children: [
                Image(
                  image: NetworkImage(
                    'https://cdn.wallpapersafari.com/91/6/DegOAJ.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/flowers-against-sky_23-2149417198.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt5f18c2119ce26485/6668df65db90945e0caf9be6/beautiful-flowers-lotus.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/city-park_1127-3330.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://cdn.wallpapersafari.com/91/6/DegOAJ.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/flowers-against-sky_23-2149417198.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt5f18c2119ce26485/6668df65db90945e0caf9be6/beautiful-flowers-lotus.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/city-park_1127-3330.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://cdn.wallpapersafari.com/91/6/DegOAJ.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/flowers-against-sky_23-2149417198.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt5f18c2119ce26485/6668df65db90945e0caf9be6/beautiful-flowers-lotus.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/city-park_1127-3330.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://cdn.wallpapersafari.com/91/6/DegOAJ.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/flowers-against-sky_23-2149417198.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt5f18c2119ce26485/6668df65db90945e0caf9be6/beautiful-flowers-lotus.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/city-park_1127-3330.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://cdn.wallpapersafari.com/91/6/DegOAJ.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/flowers-against-sky_23-2149417198.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://images.contentstack.io/v3/assets/bltcedd8dbd5891265b/blt5f18c2119ce26485/6668df65db90945e0caf9be6/beautiful-flowers-lotus.jpg',
                  ),
                ),
                Image(
                  image: NetworkImage(
                    'https://img.freepik.com/free-photo/city-park_1127-3330.jpg',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

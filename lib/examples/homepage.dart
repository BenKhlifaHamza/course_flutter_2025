import 'package:course_flutter_2025/examples/itemdetails.dart';
import 'package:course_flutter_2025/examples/staticdata.dart';
import 'package:flutter/material.dart';

class HomePageExampleOne extends StatefulWidget {
  const HomePageExampleOne({super.key});

  @override
  State<HomePageExampleOne> createState() => _HomePageExampleOneState();
}

class _HomePageExampleOneState extends State<HomePageExampleOne> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
      child: SingleChildScrollView(
        // physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchRow(),
            const SizedBox(height: 24),
            const _CustomTitle(title: "Categories"),
            const SizedBox(height: 16),
            _buildCategoryList(),
            const SizedBox(height: 24),
            const _CustomTitle(title: "Best Selling"),
            const SizedBox(height: 16),
            _buildItemsGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          flex: 9,
          child: TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[100],
              hintText: "Search",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: IconButton(
            highlightColor: Colors.transparent,
            onPressed: () {},
            icon: const Icon(Icons.menu, size: 35),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categoriesList.length,
        itemBuilder: (context, index) {
          final category = categoriesList[index];
          return _CustomCategoryItem(
            categoryLabel: category['label']!,
            categoryImg: category['img']!,
          );
        },
      ),
    );
  }

  Widget _buildItemsGrid() {
    return SizedBox(
      // height: 480,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: itemsList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.6,
          crossAxisSpacing: 8,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final itemData = itemsList[index];
          return _CustomItemCard(itemData: itemData);
        },
      ),
    );
  }
}

// Title Widget
class _CustomTitle extends StatelessWidget {
  final String title;
  const _CustomTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    );
  }
}

// Category Item Widget
class _CustomCategoryItem extends StatelessWidget {
  final String categoryLabel;
  final String categoryImg;

  const _CustomCategoryItem({
    required this.categoryLabel,
    required this.categoryImg,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(8.0),
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(60),
            color: Colors.grey[200],
          ),
          child: Image.asset(categoryImg, height: 60, width: 60),
        ),
        Text(
          categoryLabel,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

// Item Card Widget
class _CustomItemCard extends StatelessWidget {
  final Map<String, dynamic> itemData;

  const _CustomItemCard({required this.itemData});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (BuildContext context) {
              return ItemDetailsExampleOne(itemData: itemData);
            },
          ),
        );
      },
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha(25),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Image.asset(
                  itemData['img'],
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    itemData['name'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    itemData['description'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$ ${itemData['price']}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 188, 142, 4),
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

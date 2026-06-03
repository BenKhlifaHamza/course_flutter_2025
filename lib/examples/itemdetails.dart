import 'package:flutter/material.dart';

class ItemDetailsExampleOne extends StatefulWidget {
  final Map<String, dynamic> itemData;
  const ItemDetailsExampleOne({super.key, required this.itemData});

  @override
  State<ItemDetailsExampleOne> createState() => _ItemDetailsExampleOneState();
}

class _ItemDetailsExampleOneState extends State<ItemDetailsExampleOne> {
  int selectedImgIndex = 0;
  int? selectedColorIndex;
  int? selectedSizeIndex;

  @override
  Widget build(BuildContext context) {
    final itemData = widget.itemData;
    final List<String> imgsList = itemData['imgsList'];
    final List<Map<String, dynamic>> colorsList = itemData['colors'];
    final List<dynamic> sizesList = itemData['sizes'];

    return Scaffold(
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImageCarousel(imgsList),
            _buildTitle(itemData['name']),
            const Divider(indent: 100, endIndent: 100),
            _buildDescription(itemData['description']),
            _buildPrice(itemData['price']),
            _buildColors(colorsList),
            _buildSizes(sizesList),
            const SizedBox(height: 16),
            _buildAddToCartButton(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.grey.shade200,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: const Icon(Icons.arrow_back),
      ),
      actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.menu, size: 30)),
      ],
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.toll_rounded, size: 30),
          Text(
            "Gispy ",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            " Bee",
            style: TextStyle(
              color: Color.fromARGB(255, 188, 142, 4),
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCarousel(List<String> imgsList) {
    return SizedBox(
      height: 400,
      child: ColoredBox(
        color: Colors.grey.shade200,
        child: Column(
          children: [
            Expanded(
              flex: 7,
              child: PageView.builder(
                itemCount: imgsList.length,
                onPageChanged:
                    (index) => setState(() {
                      selectedImgIndex = index;
                    }),
                itemBuilder: (_, index) => Image.asset(imgsList[index]),
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  imgsList.length,
                  (index) => Icon(
                    Icons.brightness_1_sharp,
                    size: selectedImgIndex == index ? 25 : 20,
                    color:
                        selectedImgIndex == index
                            ? Colors.deepOrange
                            : Colors.grey.shade400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String name) => Container(
    margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
    alignment: Alignment.center,
    child: Text(
      name,
      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
    ),
  );

  Widget _buildDescription(String description) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    child: Text(description, style: const TextStyle(fontSize: 18)),
  );

  Widget _buildPrice(dynamic price) => Text(
    "\$$price",
    style: const TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold,
      color: Colors.amber,
    ),
  );

  Widget _buildColors(List<Map<String, dynamic>> colorsList) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(colorsList.length, (index) {
        final color = colorsList[index];
        final isSelected = selectedColorIndex == index;
        return GestureDetector(
          onTap:
              () => setState(() {
                selectedColorIndex = index;
              }),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.black : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Icon(Icons.circle, color: Color(color['hex']), size: 25),
          ),
        );
      }),
    ),
  );

  Widget _buildSizes(List<dynamic> sizesList) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: List.generate(sizesList.length, (index) {
        final size = sizesList[index];
        final isSelected = selectedSizeIndex == index;
        return GestureDetector(
          onTap:
              () => setState(() {
                selectedSizeIndex = index;
              }),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 8.0,
            ),
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(
              "$size",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ),
        );
      }),
    ),
  );

  Widget _buildAddToCartButton() => MaterialButton(
    height: 60,
    minWidth: 220,
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
    color: Colors.black,
    textColor: Colors.white,
    onPressed: () {
      debugPrint(
        "Item Added To Cart! Color: $selectedColorIndex, Size: $selectedSizeIndex",
      );
    },
    child: const Text("Add To Cart"),
  );
}

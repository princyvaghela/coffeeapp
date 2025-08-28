import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_page.dart';
import 'order_page.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  int selectedName = 0;

  List size = [
    {"name": "S"},
    {"name": "M"},
    {"name": "L"},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () => Get.to(const HomePage()),
          child: const Icon(Icons.arrow_back_ios_new_outlined, size: 25),
        ),
        title: const Center(
          child: Text(
            "Detail",
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(15),
            child: Icon(Icons.favorite_border_outlined, size: 25),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.02,
            ),
            child: Image.asset(
              "assets/Rectangle 1706.png",
              width: width,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Cappucino",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "with Chocolate",
                  style: TextStyle(color: Color(0xff9B9B9B), fontSize: 12),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.015,
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Color(0xffFBBE21)),
                const SizedBox(width: 5),
                const Text(
                  "4.8",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 5),
                const Text(
                  "(230)",
                  style: TextStyle(color: Color(0xff808080), fontSize: 10),
                ),
                const Spacer(),
                Row(
                  children: [
                    Image.asset("assets/Frame 19.png", width: 40, height: 40),
                    const SizedBox(width: 10),
                    Image.asset("assets/Frame 20.png", width: 40, height: 40),
                  ],
                ),
              ],
            ),
          ),
          Divider(
            color: const Color(0xffEAEAEA),
            thickness: 1,
            indent: width * 0.05,
            endIndent: width * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: const Text(
              "Description",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.01,
            ),
            child: const Text(
              "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee\nand 85ml of fresh milk the fo.. ",
              style: TextStyle(color: Color(0xff9B9B9B), fontSize: 16),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: width * 0.05),
            child: const Row(
              children: [
                Text(
                  "Read More",
                  style: TextStyle(
                    color: Color(0xffC67C4E),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: width * 0.05, top: height * 0.025),
            child: const Text(
              "Size",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: height * 0.01),
          SizedBox(
            height: height * 0.06,
            child: ListView.builder(
              itemCount: size.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final isSelected = selectedName == index;
                return Padding(
                  padding: EdgeInsets.only(left: width * 0.05),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        selectedName = index;
                      });
                    },
                    child: Container(
                      width: width * 0.22,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: isSelected
                            ? const Color(0XFFFFF5EE)
                            : Colors.white,
                        border: Border.all(color: const Color(0XFFC67C4E)),
                      ),
                      child: Center(
                        child: Text(
                          "${size[index]["name"]}",
                          style: const TextStyle(
                            fontSize: 20,
                            color: Color(0xffC67C4E),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Divider(
            color: const Color(0xffEAEAEA),
            thickness: 1,
            indent: width * 0.05,
            endIndent: width * 0.05,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.02,
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Price",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "\$ 4.53",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Color(0xffC67C4E),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                InkWell(
                  onTap: () => Get.to(const OrderScreen()),
                  child: Container(
                    width: width * 0.5,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      color: const Color(0xffC67C4E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        "Buy Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      ),
                    ),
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

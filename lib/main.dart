import 'package:flutter/material.dart';

void main() {
  runApp(const SmartCartApp());
}

class SmartCartApp extends StatelessWidget {
  const SmartCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartCart',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: const HomePage(),
    );
  }
}

class Product {
  final String name;
  final int price;

  Product(this.name, this.price);
}

String formatRupiah(int angka) {
  String hasil = angka.toString();

  RegExp regExp = RegExp(r'(\d+)(\d{3})');

  while (regExp.hasMatch(hasil)) {
    hasil = hasil.replaceAllMapped(
      regExp,
      (Match m) => '${m[1]}.${m[2]}',
    );
  }

  return 'Rp $hasil';
}

String getEmoji(String productName) {
  switch (productName.toLowerCase()) {
    case 'laptop':
      return '💻';

    case 'mouse':
      return '🖱';

    case 'keyboard':
      return '⌨';

    case 'headset':
      return '🎧';

    case 'flashdisk':
      return '💾';
   
    case 'ssd':
      return '💽';
  
    case 'monitor':
      return '🖥';

    case 'powerbank':
      return '🔋';

    default:
      return '🛍';
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = true;

  List<Product> products = [];

  List<Product> cart = [];

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    setState(() {
      products = [
        Product("Laptop", 5000000),
        Product("Mouse", 150000),
        Product("Keyboard", 250000),
        Product("Headset", 300000),
        Product("Flashdisk", 100000),
	Product("SSD", 750000),
        Product("Monitor", 2000000),
      ];

      isLoading = false;
    });
  }

  void addCustomProduct(
    String name,
    int price,
  ) {
    setState(() {
      products.add(
        Product(name, price),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor:
            const Color(0xFFFFF5F8),

        appBar: AppBar(
          title: const Text(
            "TechCart: Personal Shopping Assistant",
          ),
          backgroundColor:
              Colors.pink,

          actions: [
            IconButton(
              icon: const Icon(
                Icons.add_box,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AddProductScreen(
                      onAddProduct:
                          addCustomProduct,
                    ),
                  ),
                );
              },
            ),

            Stack(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart,
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CartScreen(
                          cart: cart,
                        ),
                      ),
                    );
                  },
                ),

                if (cart.isNotEmpty)
                  Positioned(
                    right: 5,
                    top: 5,

                    child: Container(
                      padding:
                          const EdgeInsets.all(
                              4),

                      decoration:
                          const BoxDecoration(
                        color: Colors.red,
                        shape:
                            BoxShape.circle,
                      ),

                      child: Text(
                        cart.length
                            .toString(),

                        style:
                            const TextStyle(
                          color:
                              Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),

        body: isLoading
            ? const Center(
                child:
                    CircularProgressIndicator(),
              )
            : ListView.builder(
                itemCount:
                    products.length,

                itemBuilder:
                    (context, index) {

                  final product =
                      products[index];

                  return Card(
                    margin:
                        const EdgeInsets.all(
                            10),

                    color:
                        Colors.pink
                            .shade50,

                    child: ListTile(
                      leading: CircleAvatar(
  			backgroundColor: Colors.pink.shade100,
  			child: Text(
   			  getEmoji(product.name),
 		          style: const TextStyle(
    			    fontSize: 20,
  			  ),
 		        ),
                      ),

                      title: Text(
                        product.name,
                      ),

                      subtitle: Text(
                        formatRupiah(
                          product.price,
                        ),
                      ),

                      trailing:
                          ElevatedButton(
                        onPressed: () {

                          setState(() {
                            cart.add(
                              product,
                            );
                          });

                          ScaffoldMessenger.of(
                                  context)
                              .showSnackBar(
                            SnackBar(
                              backgroundColor:
                                  Colors
                                      .pink,

                              content:
                                  Text(
                                "${product.name} ditambahkan ke keranjang",
                              ),
                            ),
                          );
                        },

                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              Colors.pink,
                        ),

                        child:
                            const Text(
                          "Tambah",

                          style:
                              TextStyle(
                            color: Colors
                                .white,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
class AddProductScreen extends StatefulWidget {
  final Function(
    String,
    int,
  ) onAddProduct;

  const AddProductScreen({
    super.key,
    required this.onAddProduct,
  });

  @override
  State<AddProductScreen>
      createState() =>
          _AddProductScreenState();
}

class _AddProductScreenState
    extends State<AddProductScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final TextEditingController
      nameController =
          TextEditingController();

  final TextEditingController
      priceController =
          TextEditingController();

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        backgroundColor:
            const Color(
                0xFFFFF5F8),

        appBar: AppBar(
          title: const Text(
            "➕ Tambah Barang",
          ),
          backgroundColor:
              Colors.pink,
        ),

        body: Padding(
          padding:
              const EdgeInsets.all(
                  20),

          child: Form(
            key: _formKey,

            child: Column(
              children: [

                TextFormField(
                  controller:
                      nameController,

                  decoration:
                      const InputDecoration(
                    labelText:
                        "Nama Barang",
                    border:
                        OutlineInputBorder(),
                  ),

                  validator:
                      (value) {

                    if (value ==
                            null ||
                        value
                            .trim()
                            .isEmpty) {

                      return "Nama barang wajib diisi";
                    }

                    return null;
                  },
                ),

                const SizedBox(
                  height: 15,
                ),

                TextFormField(
                  controller:
                      priceController,

                  keyboardType:
                      TextInputType
                          .number,

                  decoration:
                      const InputDecoration(
                    labelText:
                        "Harga Barang",
                    border:
                        OutlineInputBorder(),
                  ),

                  validator:
                      (value) {

                    if (value ==
                            null ||
                        value
                            .trim()
                            .isEmpty) {

                      return "Harga wajib diisi";
                    }

                    if (int.tryParse(
                            value) ==
                        null) {

                      return "Harga harus berupa angka";
                    }

                    return null;
                  },
                ),

                const SizedBox(
                  height: 20,
                ),

                SizedBox(
                  width:
                      double.infinity,

                  child:
                      ElevatedButton(

                    onPressed: () {

                      if (_formKey
                          .currentState!
                          .validate()) {

                        widget
                            .onAddProduct(
                          nameController
                              .text,

                          int.parse(
                            priceController
                                .text,
                          ),
                        );

                        ScaffoldMessenger
                                .of(
                                    context)
                            .showSnackBar(
                          const SnackBar(
                            content:
                                Text(
                              "Barang berhasil ditambahkan",
                            ),
                          ),
                        );

                        Navigator.pop(
                            context);
                      }
                    },

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          Colors.pink,
                    ),

                    child:
                        const Text(
                      "Tambah Barang",

                      style:
                          TextStyle(
                        color: Colors
                            .white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class CartScreen extends StatelessWidget {
  final List<Product> cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    int total = cart.fold(
      0,
      (sum, item) => sum + item.price,
    );

    return SafeArea(
      child: Scaffold(
        backgroundColor:
            const Color(0xFFFFF5F8),

        appBar: AppBar(
          title: const Text(
            "🛒 Keranjang",
          ),
          backgroundColor:
              Colors.pink,

          actions: [
            IconButton(
              icon: const Icon(
                Icons.analytics,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ReportScreen(
                      cart: cart,
                    ),
                  ),
                );
              },
            ),
          ],
        ),

        body: cart.isEmpty
            ? const Center(
                child: Text(
                  "Keranjang masih kosong",
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount:
                          cart.length,

                      itemBuilder:
                          (context, index) {

                        final item =
                            cart[index];

                        return Card(
                          margin:
                              const EdgeInsets.all(
                                  10),

                          child: ListTile(
                            leading:
                                const Icon(
                              Icons
                                  .shopping_cart,
                              color:
                                  Colors.pink,
                            ),

                            title:
                                Text(
                              item.name,
                            ),

                            subtitle:
                                Text(
                              formatRupiah(
                                item.price,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Container(
                    width:
                        double.infinity,

                    padding:
                        const EdgeInsets.all(
                            20),

                    color:
                        Colors.pink
                            .shade100,

                    child: Text(
                      "Total Belanja : ${formatRupiah(total)}",

                      textAlign:
                          TextAlign.center,

                      style:
                          const TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class ReportScreen extends StatelessWidget {
  final List<Product> cart;

  const ReportScreen({
    super.key,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {

    if (cart.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "📊 Ringkasan",
          ),
          backgroundColor:
              Colors.pink,
        ),

        body: const Center(
          child: Text(
            "Belum ada data belanja",
          ),
        ),
      );
    }

    int total = cart.fold(
      0,
      (sum, item) =>
          sum + item.price,
    );

    double average =
        total / cart.length;

    Product termahal =
        cart.reduce(
      (a, b) =>
          a.price > b.price
              ? a
              : b,
    );

    Product termurah =
        cart.reduce(
      (a, b) =>
          a.price < b.price
              ? a
              : b,
    );

    return SafeArea(
      child: Scaffold(
        backgroundColor:
            const Color(0xFFFFF5F8),

        appBar: AppBar(
          title: const Text(
            "📊 Ringkasan Belanja",
          ),
          backgroundColor:
              Colors.pink,
        ),

        body: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
                  20),

          child: Column(
            children: [

              _card(
                "Total Belanja",
                formatRupiah(
                    total),
              ),

              const SizedBox(
                height: 15,
              ),

              _card(
                "Rata-rata Harga",
                formatRupiah(
                  average.toInt(),
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              _card(
                "Barang Termahal",
                termahal.name,
              ),

              const SizedBox(
                height: 15,
              ),

              _card(
                "Barang Termurah",
                termurah.name,
              ),

              const SizedBox(
                height: 25,
              ),

              Container(
                width:
                    double.infinity,

                padding:
                    const EdgeInsets.all(
                        20),

                decoration:
                    BoxDecoration(
                  color: Colors
                      .pink
                      .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                              20),
                ),

                child: Text(
                  "Anda membeli ${cart.length} barang.\n\n"
                  "Total pengeluaran sebesar ${formatRupiah(total)}.\n\n"
                  "Barang termahal adalah ${termahal.name} dan barang termurah adalah ${termurah.name}.",

                  style:
                      const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(
    String title,
    String value,
  ) {
    return Container(
      width: double.infinity,

      padding:
          const EdgeInsets.all(
              20),

      decoration:
          BoxDecoration(
        color:
            Colors.pink.shade100,

        borderRadius:
            BorderRadius.circular(
                20),
      ),

      child: Column(
        children: [

          Text(
            title,
            style:
                const TextStyle(
              fontSize: 16,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            value,
            style:
                const TextStyle(
              fontSize: 22,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
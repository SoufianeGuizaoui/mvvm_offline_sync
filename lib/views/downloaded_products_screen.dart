import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/downloaded_products_viewmodel.dart';

class DownloadedProductsScreen extends StatefulWidget {
  const DownloadedProductsScreen({super.key});

  @override
  State<DownloadedProductsScreen> createState() => _DownloadedProductsScreenState();
}

class _DownloadedProductsScreenState extends State<DownloadedProductsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DownloadedProductsViewModel>(context, listen: false).loadDownloadedProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<DownloadedProductsViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Downloaded Items (Offline)'),
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.downloadedProducts.isEmpty
              ? const Center(child: Text('No offline items found.'))
              : ListView.builder(
                  itemCount: viewModel.downloadedProducts.length,
                  itemBuilder: (context, index) {
                    final product = viewModel.downloadedProducts[index];
                    return ListTile(
                      leading: const Icon(Icons.folder_special, color: Colors.green),
                      title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                      subtitle: Text('\$${product.price.toString()}'),
                    );
                  },
                ),
    );
  }
}
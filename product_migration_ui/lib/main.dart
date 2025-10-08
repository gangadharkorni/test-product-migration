import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:pretty_diff_text/pretty_diff_text.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uni_links/uni_links.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/hierarchy/hierarchy_widget.dart';
import 'package:papa_johns/hierarchy_product_comparison.dart';
import 'product_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product MDM',
      theme: PJThemes.lightTheme,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  late final ScrollController _sourceScrollController;
  late final ScrollController _destinationScrollController;
  String _status = '';
  String _sourceData = '';
  String _destinationData = '';
  bool _isLoading = false;
  bool _isSyncing = false;
  String _sourceEnv = 'qa';
  String _destEnv = 'test';
  String? _userName;
  StreamSubscription? _sub;
  final _storage = const FlutterSecureStorage();
  bool _isHierarchyComparing = false;
  List<HierarchyProductComparison> _hierarchyDifferences = [];

  @override
  void initState() {
    super.initState();
    _sourceScrollController = ScrollController();
    _destinationScrollController = ScrollController();

    _sourceScrollController.addListener(() {
      if (!_isSyncing) {
        _isSyncing = true;
        _destinationScrollController.jumpTo(_sourceScrollController.offset);
        _isSyncing = false;
      }
    });

    _destinationScrollController.addListener(() {
      if (!_isSyncing) {
        _isSyncing = true;
        _sourceScrollController.jumpTo(_destinationScrollController.offset);
        _isSyncing = false;
      }
    });
    _handleIncomingLinks();
    _checkToken();
  }

  void _checkToken() async {
    final token = await _storage.read(key: 'auth_token');
    if (token != null) {
      final user = await ProductService.getUser();
      setState(() {
        _userName = user['name'];
      });
    }
  }

  void _handleIncomingLinks() async {
    if (kIsWeb) {
      final initialUri = await getInitialUri();
      _processUri(initialUri);
    } else {
      _sub = uriLinkStream.listen((Uri? uri) {
        _processUri(uri);
      }, onError: (err) {
        // Handle error
      });
    }
  }

  void _processUri(Uri? uri) async {
    if (uri != null && uri.queryParameters.containsKey('token')) {
      final token = uri.queryParameters['token'];
      if (token != null) {
        await _storage.write(key: 'auth_token', value: token);
        _checkToken();
      }
    }
  }

  @override
  void dispose() {
    _sourceScrollController.dispose();
    _destinationScrollController.dispose();
    _controller.dispose();
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _login() async {
    final Uri url = Uri.parse('https://localhost/oauth2/authorization/azure');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, webOnlyWindowName: '_self');
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> _logout() async {
    await _storage.delete(key: 'auth_token');
    setState(() {
      _userName = null;
    });
    final Uri url = Uri.base.resolve('/logout');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, webOnlyWindowName: '_self');
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> _migrateProduct() async {
    setState(() {
      _isLoading = true;
      _status = 'Migrating product: ${_controller.text}';
    });

    try {
      await ProductService.migrateProduct(_controller.text, _sourceEnv, _destEnv);
      setState(() {
        _status = 'Successfully migrated product: ${_controller.text}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _status = 'Error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _status = '';
      _sourceData = '';
      _destinationData = '';
      _hierarchyDifferences = [];
    });
  }

  Future<void> _compareProducts() async {
    setState(() {
      _isLoading = true;
      _status = 'Comparing product: ${_controller.text}';
      _sourceData = '';
      _destinationData = '';
    });

    try {
      final productComparison = await ProductService.compareProduct(_controller.text, _sourceEnv, _destEnv);

      setState(() {
        _sourceData = productComparison.sourceProductJson;
        _destinationData = productComparison.destinationProductJson ?? '{\n  "message": "Product not found in destination environment"\n}';
        _status = 'Compared product: ${_controller.text}';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _status = 'Error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  Future<void> _compareHierarchy() async {
    setState(() {
      _isHierarchyComparing = true;
      _status = 'Comparing hierarchy...';
      _hierarchyDifferences = [];
    });

    try {
      final differences = await ProductService.compareHierarchy('Products', _sourceEnv, _destEnv);
      setState(() {
        _hierarchyDifferences = differences;
        _status = 'Found ${differences.length} products with differences.';
        _isHierarchyComparing = false;
      });
    } catch (e) {
      setState(() {
        _status = 'Error comparing hierarchy: ${e.toString()}';
        _isHierarchyComparing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            PJIcon(PJAssetIcon.pjLogoStacked, iconSize: PJIconSize.xl),
            SizedBox(width: 8),
            Text('Product MDM'),
          ]
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.account_tree),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              tooltip: 'Open Product Hierarchy',
            );
          },
        ),
        actions: [
          if (_userName != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text('Welcome, $_userName')),
            ),
          if (_userName != null)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: _logout,
            )
          else
            IconButton(
              icon: const Icon(Icons.login),
              onPressed: _login,
            ),
        ],
      ),
      drawer: Drawer(
        width: 400,
        child: ProductHierarchyWidget(
          rootProductId: 'Products',
          environment: _sourceEnv,
          onLeafNodeSelected: (productId) {
            _controller.text = productId;
            Navigator.of(context).pop(); // Close the drawer
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _userName != null
              ? <Widget>[
                  TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Product ID',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      const Text('Source:'),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: _sourceEnv,
                        onChanged: (String? newValue) {
                          setState(() {
                            _sourceEnv = newValue!;
                          });
                        },
                        items: <String>['test', 'qa', 'prod']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                      const SizedBox(width: 20),
                      const Text('Destination:'),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: _destEnv,
                        onChanged: (String? newValue) {
                          setState(() {
                            _destEnv = newValue!;
                          });
                        },
                        items: <String>['test', 'qa', 'prod']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: _isLoading ? null : _compareProducts,
                        child: const Text('Compare'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _migrateProduct,
                        child: const Text('Migrate'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _isLoading || _isHierarchyComparing ? null : _compareHierarchy,
                        child: const Text('Compare Hierarchy'),
                      ),
                      const SizedBox(width: 10),
                      TextButton(
                        onPressed: _clear,
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (_isLoading || _isHierarchyComparing)
                    const Center(child: CircularProgressIndicator())
                  else
                    Text(_status),
                  const SizedBox(height: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_hierarchyDifferences.isNotEmpty)
                          SizedBox(
                            height: 200,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Hierarchy Differences', style: TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 10),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: _hierarchyDifferences.length,
                                    itemBuilder: (context, index) {
                                      final diff = _hierarchyDifferences[index];
                                      return ListTile(
                                        title: Text(diff.source.name ?? diff.source.id ?? 'Unknown'),
                                        subtitle: Text(diff.source.id ?? 'No ID'),
                                        onTap: () {
                                          setState(() {
                                            _sourceData = diff.source.toJsonString();
                                            _destinationData = diff.destination?.toJsonString() ?? '{\n  "message": "Product not found in destination environment"\n}';
                                            _controller.text = diff.source.id ?? '';
                                          });
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (_sourceData.isNotEmpty)
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: <Widget>[
                                      Text('Source ($_sourceEnv)',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 10),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          controller: _sourceScrollController,
                                          child: PrettyDiffText(
                                            oldText: _destinationData,
                                            newText: _sourceData,
                                            defaultTextStyle:
                                                const TextStyle(fontSize: 12.0),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: <Widget>[
                                      Text('Destination ($_destEnv)',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 10),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          controller: _destinationScrollController,
                                          child: PrettyDiffText(
                                            oldText: _sourceData,
                                            newText: _destinationData,
                                            defaultTextStyle:
                                                const TextStyle(fontSize: 12.0),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ]
              : <Widget>[
                  const Spacer(),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Please log in to use the application.'),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _login,
                          child: const Text('Login'),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
        ),
      ),
    );
  }
}

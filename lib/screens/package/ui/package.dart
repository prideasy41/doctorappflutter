import 'dart:async';

import 'package:flutter/material.dart';

import '../../../appquanty/constantcolor.dart';
import '../../../client/dio_client.dart';
import '../../../const/api.dart';

import '../model/package_resp.dart';

class Packagepage extends StatefulWidget {
  const Packagepage({super.key});
  @override
  State<Packagepage> createState() => _PackagepageState();
}

class _PackagepageState extends State<Packagepage> {
  Resp_searchdescription? selectedItem;
  List<Resp_searchdescription> prescription = [];
  bool isLoading = false;
  Timer? _debounce;

  late Future<List<Resp_co>> futureco;

  List<Resp_co> prescription_co = [];

  Future<List<Resp_searchdescription>> F_getuserapi(String input) async {
    try {
      final response = await dio.post(
        search_description,
        data: {
          'Userid': 1,
          'Search': input,
          'Searchfield': 'CO',
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((e) => Resp_searchdescription.fromJson(e))
              .toList();
        } else {
          throw Exception("Response is not a list");
        }
      } else {
        throw Exception("Status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching users: $e");
    }
  }

  void _searchPatients(String input) async {
    if (input.isEmpty) {
      setState(() => prescription = []);
      return;
    }

    setState(() => isLoading = true);

    try {
      final result = await F_getuserapi(input);
      setState(() {
        prescription = result;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("API error: $e");
      setState(() => isLoading = false);
    }
  }

  Future<List<Resp_co>> F_getco() async {
    try {
      final response = await dio.post(
        co_list,
        data: {
          'Userid': 2,
        },
      );

      if (response.statusCode == 200) {
        if (response.data is List) {
          List<dynamic> data = response.data;
          return data
              .map((json) => Resp_co.fromJson(json))
              .toList();
        } else {
          throw Exception("Response is not a list");
        }
      } else {
        throw Exception("Status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching users: $e");
    }
  }

  void initState() {
    super.initState();
    futureco = F_getco();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Convert Package")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Search CO:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            FutureBuilder<List<Resp_co>>(
              future: futureco,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text("Error: ${snapshot.error}");
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Text("No data found");
                }

                prescription_co = snapshot.data!;

                return Autocomplete<Resp_co>(
                  displayStringForOption: (Resp_co option) => option.Description ?? '',

                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return const Iterable<Resp_co>.empty();
                    }
                    return prescription_co.where((Resp_co option) {
                      return option.Description!
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase());
                    });
                  },

                  onSelected: (Resp_co selection) {
                    debugPrint('You selected: ${selection.Description}');
                    setState(() {
                      selectedItem = selection as Resp_searchdescription?;
                      // or keep another variable like:
                      // selectedCo = selection;
                    });
                  },
                  fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        labelText: 'Enter Co',
                        border: const OutlineInputBorder(),
                        suffixIcon: isLoading
                            ? const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                            : null,
                      ),
                    );
                  },
                );
              },
            ),

            const Text(
              'Search DEscription:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Autocomplete<Resp_searchdescription>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<Resp_searchdescription>.empty();
                }
                // Call API with debounce
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce =
                    Timer(const Duration(milliseconds: 300), () {
                      _searchPatients(textEditingValue.text);
                    });
                return prescription;
              },
              displayStringForOption: (Resp_searchdescription option) =>
              option.Description, // ✅ Show description
              onSelected: (Resp_searchdescription selection) {
                debugPrint(
                    "Selected: ${selection.Description} (ID: ${selection.Id})");
                setState(() {
                  selectedItem = selection;
                });
              },
              fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    labelText: 'Enter Description',
                    border: const OutlineInputBorder(),
                    suffixIcon: isLoading
                        ? const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : null,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
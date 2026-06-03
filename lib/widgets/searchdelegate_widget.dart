import 'package:course_flutter_2025/data/static_datat.dart';
import 'package:flutter/material.dart';

Widget searchDelegateWidget(BuildContext context) {
  return Center(
    child: IconButton(
      onPressed:
          () => showSearch(context: context, delegate: _CustomSearchDelegate()),
      icon: Icon(Icons.search),
    ),
  );
}

class _CustomSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Text("Final Result");
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<Map<String, dynamic>> filtredEmployeesList =
        employeesList
            .where(
              (employee) =>
                  employee['first_name'].toString().toLowerCase().contains(
                    query.toLowerCase(),
                  ) ||
                  employee['last_name'].toString().toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList();

    return ListView.builder(
      itemCount: filtredEmployeesList.length,
      itemBuilder: (BuildContext context, int index) {
        final Map<String, dynamic> employee = filtredEmployeesList[index];
        return ListTile(
          onTap: () => showResults(context),
          title: Text("${employee['first_name']} ${employee['last_name']}"),
          subtitle: Text("${employee['job_title']}"),
        );
      },
    );
  }
}

# EX NO: 8

# WRITE A MOBILE APPLICATION THAT MAKES USE OF RSS FEED

## AIM

To retrieve and display news articles from an RSS feed in a Flutter application.

## ALGORITHM

1. Start the Flutter application.
2. Send an HTTP GET request to the BBC Technology RSS feed URL.
3. Check the HTTP response status to verify successful data retrieval.
4. Parse the received XML document using the XML package.
5. Extract the title, link, and description of each RSS item.
6. Store the extracted news articles in a list.
7. Display the news articles in a scrollable ListView.
8. Display a loading indicator while fetching the RSS feed.
9. Provide a refresh option to retrieve the latest RSS entries.
10. Display an error message if the RSS feed cannot be retrieved.
11. Execute the application and verify the output.

## SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator or Android Device
- `http` package
- `xml` package
- Internet connection

## PROGRAM

**File: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

class FeedItem {
  final String title, link, description;

  FeedItem(this.title, this.link, this.description);
}

Future<List<FeedItem>> fetchFeed() async {
  final response = await http.get(
    Uri.parse(
      'https://feeds.bbci.co.uk/news/technology/rss.xml',
    ),
  );

  if (response.statusCode != 200) {
    throw Exception(
      'RSS request failed: ${response.statusCode}',
    );
  }

  final xml = XmlDocument.parse(response.body);

  return xml.findAllElements('item').take(20).map((e) {
    return FeedItem(
      e.getElement('title')?.innerText ?? 'Untitled',
      e.getElement('link')?.innerText ?? '',
      e.getElement('description')?.innerText ?? '',
    );
  }).toList();
}

void main() => runApp(const RssDemo());

class RssDemo extends StatelessWidget {
  const RssDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const FeedPage(),
      );
}

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  late Future<List<FeedItem>> future = fetchFeed();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('CampusPulse RSS News'),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  future = fetchFeed();
                });
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: FutureBuilder<List<FeedItem>>(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.connectionState ==
                ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Unable to load feed: ${snapshot.error}',
                ),
              );
            }

            final items = snapshot.data ?? [];

            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) => Card(
                child: ListTile(
                  leading: const Icon(Icons.rss_feed),
                  title: Text(items[i].title),
                  subtitle: Text(
                    items[i].description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
        ),
      );
}
```

## EXECUTION COMMAND

Install the required packages:

```bash
flutter pub add http xml
```

Run the application:

```bash
flutter pub get
flutter run
```

**Android Internet Permission:**

Add this permission inside `android/app/src/main/AndroidManifest.xml`, before the `application` tag:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## OUTPUT

![alt text](image-7.png)

1. The application displays the CampusPulse RSS News screen.
2. The application retrieves news articles from the BBC Technology RSS feed.
3. A loading indicator appears while retrieving news.
4. The news article titles and descriptions are displayed in a scrollable list.
5. The refresh icon retrieves the latest RSS entries.
6. An error message is displayed if the RSS feed cannot be retrieved.

## RESULT

Thus, the RSS-based news reader application was developed successfully using Flutter. The application retrieved news articles from the BBC Technology RSS feed, parsed the XML data, and displayed the article titles and descriptions in a scrollable list. The refresh functionality was also implemented successfully.
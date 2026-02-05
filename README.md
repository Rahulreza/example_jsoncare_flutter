## JsonCare Flutter Example

This project demonstrates how to use the `jsoncare_flutter` package to safely fetch and parse data from an API (JSONPlaceholder) without fearing runtime crashes due to type mismatches.

## 🚀 Features Demonstrated
- **Safe Parsing**: Handling dynamic API responses where types might mismatch.
- **Model Generation**: Using `jsoncare_flutter` CLI to generate robust model classes.
- **API Integration**: Fetching lists of data using `http`.

## 🛠 Step-by-Step Implementation Guide

### 1. Add Dependencies
First, we added the necessary packages to `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  jsoncare_flutter: ^1.0.0
  http: ^1.2.0
```

Run:
```bash
flutter pub get
```

### 2. Generate Model with CLI
We used the `jsoncare_flutter` CLI to generate the `Post` model directly from the raw JSON response of `https://jsonplaceholder.typicode.com/posts`.

**Command:**
```bash
dart run jsoncare_flutter generate --name Post --code '{"userId": 1, "id": 1, "title": "example title", "body": "example body"}'
```

**Output Location:**
- `lib/models/post/post.dart`
- `lib/models/post/models.dart`

The generated `Post.fromJson` method automatically uses `JsonCare` to safely parse fields:
```dart
factory Post.fromJson(Map<String, dynamic> json) {
  return Post(
    userId: JsonCare.intVal(json['userId']),
    id: JsonCare.intVal(json['id']),
    title: JsonCare.string(json['title']),
    body: JsonCare.string(json['body']),
  );
}
```

### 3. Consume API
In `lib/main.dart`, we fetch the data and use the generated model.

```dart
Future<List<Post>> fetchPosts() async {
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    // Safe mapping using generated Post.fromJson
    return data.map((e) => Post.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load posts');
  }
}
```

### 4. Run the App
Run the application to see the list of posts fetched from the API.

```bash
flutter run
```

## 📄 License
This example is open-source and free to specific usage.

## 🧑‍💻 Developer / ডেভেলপার

**Md. Rahul Reza**
[GitHub](https://github.com/rahulreza) | [LinkedIn](https://www.linkedin.com/in/rahul-reza) | [Website](https://www.rahulreza.com)

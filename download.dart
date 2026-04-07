import 'dart:io';

void main() async {
  final urls = {
    'add_booking.html': 'https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ8Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpbCiVodG1sXzE2NTViODk3NzRlOTQxNzg4ZWJjOTFjYTdlODY3NmJkEgsSBxDqlPX9mwQYAZIBJAoKcHJvamVjdF9pZBIWQhQxMzQzNTc5MjkzNjU4MjA5NTE4Nw&filename=&opi=89354086',
    'edit_booking.html': 'https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ8Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpbCiVodG1sXzlkMmNmZWM0MzIwZDRiMjg5NmMxYzQ0MGM5MTVjZDVlEgsSBxDqlPX9mwQYAZIBJAoKcHJvamVjdF9pZBIWQhQxMzQzNTc5MjkzNjU4MjA5NTE4Nw&filename=&opi=89354086',
    'booking_details.html': 'https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ8Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpbCiVodG1sXzIwMTdlZDRlOWU2MTQ2NGRiZDk2MGM5ZmE2YmQ2MjIwEgsSBxDqlPX9mwQYAZIBJAoKcHJvamVjdF9pZBIWQhQxMzQzNTc5MjkzNjU4MjA5NTE4Nw&filename=&opi=89354086',
    'fleet_analytics_profile.html': 'https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ8Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpbCiVodG1sXzYyZDc5YmVjNTdlNzRhOWU5ZTQ1NTg0YTU3YTEwMWM3EgsSBxDqlPX9mwQYAZIBJAoKcHJvamVjdF9pZBIWQhQxMzQzNTc5MjkzNjU4MjA5NTE4Nw&filename=&opi=89354086',
  };

  for (final entry in urls.entries) {
    try {
      final req = await HttpClient().getUrl(Uri.parse(entry.value));
      final res = await req.close();
      await res.pipe(File(entry.key).openWrite());
      print('Downloaded ${entry.key}');
    } catch (e) {
      print('Failed ${entry.key}: $e');
    }
  }
}

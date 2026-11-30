# Stock Exchange API - Dart/Flutter Client

Stock Exchange identifies trading venues worldwide by Market Identifier Code, name, or country. It provides official exchange names, acronyms, host cities, websites, and founding dates, while paid plans add regulatory MIC and LEI identifiers.

[![pub package](https://img.shields.io/pub/v/apiverve_stockexchange.svg)](https://pub.dev/packages/apiverve_stockexchange)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Stock Exchange API](https://apiverve.com/marketplace/stockexchange?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_stockexchange: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_stockexchange/apiverve_stockexchange.dart';

void main() async {
  final client = StockexchangeClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'mic': 'XNYS'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 1,
    "exchanges": [
      {
        "mic": "XNYS",
        "operatingMic": "XNYS",
        "type": "OPRT",
        "name": "NEW YORK STOCK EXCHANGE, INC.",
        "acronym": "NYSE",
        "category": "RMKT",
        "country": "US",
        "city": "NEW YORK",
        "website": "WWW.NYSE.COM",
        "lei": "549300HIIRNWMO0MKS45",
        "creationDate": "2005-05-23"
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Stock Exchange API](https://apiverve.com/marketplace/stockexchange?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/stockexchange](https://docs.apiverve.com/ref/stockexchange?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)

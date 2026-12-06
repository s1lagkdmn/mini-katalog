/// Arama için metni sadeleştirir.
/// Büyük harfleri küçültür ve Türkçe harfleri İngilizce karşılığına çevirir.
/// Böylece "kulaklik", "Kulaklık" ve "KULAKLIK" aynı sonucu verir.
String normalizeForSearch(String text) {
  const map = {
    'ı': 'i', 'I': 'i', 'İ': 'i',
    'ş': 's', 'Ş': 's',
    'ğ': 'g', 'Ğ': 'g',
    'ü': 'u', 'Ü': 'u',
    'ö': 'o', 'Ö': 'o',
    'ç': 'c', 'Ç': 'c',
  };

  final buffer = StringBuffer();
  for (final char in text.split('')) {
    buffer.write(map[char] ?? char.toLowerCase());
  }
  return buffer.toString().trim();
}

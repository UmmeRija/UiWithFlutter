import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class SurahSelectorScreen extends StatefulWidget {
  const SurahSelectorScreen({super.key});

  @override
  State<SurahSelectorScreen> createState() => _SurahSelectorScreenState();
}

class _SurahSelectorScreenState extends State<SurahSelectorScreen> {
  final List<Map<String, String>> surahs = [
    {"id": "57", "name": "Al-Hadid", "arabic": "الحديد", "page": "537", "juz": "27"},
    {"id": "58", "name": "Al-Mujadila", "arabic": "المجادلة", "page": "542", "juz": "28"},
    {"id": "59", "name": "Al-Hashr", "arabic": "الحشر", "page": "545", "juz": "28"},
    {"id": "60", "name": "Al-Mumtahina", "arabic": "الممتحنة", "page": "549", "juz": "28"},
    {"id": "61", "name": "As-Saff", "arabic": "الصف", "page": "551", "juz": "28"},
    {"id": "62", "name": "Al-Jumu'a", "arabic": "الجمعة", "page": "553", "juz": "28"},
    {"id": "63", "name": "Al-Munafiqun", "arabic": "المنافقون", "page": "555", "juz": "28"},
    {"id": "64", "name": "At-Taghabun", "arabic": "التغابن", "page": "556", "juz": "28"},
    {"id": "65", "name": "At-Talaq", "arabic": "الطلاق", "page": "558", "juz": "28"},
    {"id": "66", "name": "At-Tahrim", "arabic": "التحريم", "page": "560", "juz": "28"},
    {"id": "67", "name": "Al-Mulk", "arabic": "الملك", "page": "562", "juz": "29"},
    {"id": "68", "name": "Al-Qalam", "arabic": "القلم", "page": "564", "juz": "29"},
    {"id": "69", "name": "Al-Haqqah", "arabic": "الحاقة", "page": "566", "juz": "29"},
    {"id": "70", "name": "Al-Ma'arij", "arabic": "المعارج", "page": "568", "juz": "29"},
    {"id": "71", "name": "Nuh", "arabic": "نوح", "page": "570", "juz": "29"},
    {"id": "72", "name": "Al-Jinn", "arabic": "الجن", "page": "572", "juz": "29"},
    {"id": "73", "name": "Al-Muzzammil", "arabic": "المزمل", "page": "574", "juz": "29"},
    {"id": "74", "name": "Al-Muddathir", "arabic": "المدثر", "page": "575", "juz": "29"},
    {"id": "75", "name": "Al-Qiyamah", "arabic": "القيامة", "page": "577", "juz": "29"},
    {"id": "76", "name": "Al-Insan", "arabic": "الإنسان", "page": "578", "juz": "29"},
    {"id": "77", "name": "Al-Mursalat", "arabic": "المرسلات", "page": "580", "juz": "29"},
    {"id": "78", "name": "An-Naba", "arabic": "النبأ", "page": "582", "juz": "30"},
    {"id": "79", "name": "An-Nazi'at", "arabic": "النازعات", "page": "583", "juz": "30"},
    {"id": "80", "name": "'Abasa", "arabic": "عبس", "page": "585", "juz": "30"},
    {"id": "81", "name": "At-Takwir", "arabic": "التكوير", "page": "586", "juz": "30"},
    {"id": "82", "name": "Al-Infitar", "arabic": "الانفطار", "page": "587", "juz": "30"},
    {"id": "83", "name": "Al-Mutaffifin", "arabic": "المطففين", "page": "587", "juz": "30"},
    {"id": "84", "name": "Al-Inshiqaq", "arabic": "الانشقاق", "page": "589", "juz": "30"},
    {"id": "85", "name": "Al-Buruj", "arabic": "البروج", "page": "590", "juz": "30"},
    {"id": "86", "name": "At-Tariq", "arabic": "الطارق", "page": "591", "juz": "30"},
    {"id": "87", "name": "Al-A'la", "arabic": "الأعلى", "page": "591", "juz": "30"},
    {"id": "88", "name": "Al-Ghashiyah", "arabic": "الغاشية", "page": "592", "juz": "30"},
    {"id": "89", "name": "Al-Fajr", "arabic": "الفجر", "page": "593", "juz": "30"},
    {"id": "90", "name": "Al-Balad", "arabic": "البلد", "page": "594", "juz": "30"},
    {"id": "91", "name": "Ash-Shams", "arabic": "الشمس", "page": "595", "juz": "30"},
    {"id": "92", "name": "Al-Layl", "arabic": "الليل", "page": "595", "juz": "30"},
    {"id": "93", "name": "Ad-Duha", "arabic": "الضحى", "page": "596", "juz": "30"},
    {"id": "94", "name": "Ash-Sharh", "arabic": "الشرح", "page": "596", "juz": "30"},
    {"id": "95", "name": "At-Tin", "arabic": "التين", "page": "597", "juz": "30"},
    {"id": "96", "name": "Al-'Alaq", "arabic": "العلق", "page": "597", "juz": "30"},
    {"id": "97", "name": "Al-Qadr", "arabic": "القدر", "page": "598", "juz": "30"},
    {"id": "98", "name": "Al-Bayyinah", "arabic": "البينة", "page": "598", "juz": "30"},
    {"id": "99", "name": "Az-Zalzalah", "arabic": "الزلزلة", "page": "599", "juz": "30"},
    {"id": "100", "name": "Al-'Adiyat", "arabic": "العاديات", "page": "599", "juz": "30"},
    {"id": "101", "name": "Al-Qari'ah", "arabic": "القارعة", "page": "600", "juz": "30"},
    {"id": "102", "name": "At-Takathur", "arabic": "التكاثر", "page": "600", "juz": "30"},
    {"id": "103", "name": "Al-'Asr", "arabic": "العصر", "page": "601", "juz": "30"},
    {"id": "104", "name": "Al-Humazah", "arabic": "الهمزة", "page": "601", "juz": "30"},
    {"id": "105", "name": "Al-Fil", "arabic": "الفيل", "page": "601", "juz": "30"},
    {"id": "106", "name": "Quraish", "arabic": "قريش", "page": "602", "juz": "30"},
    {"id": "107", "name": "Al-Ma'un", "arabic": "الماعون", "page": "602", "juz": "30"},
    {"id": "108", "name": "Al-Kawthar", "arabic": "الكوثر", "page": "602", "juz": "30"},
    {"id": "109", "name": "Al-Kafirun", "arabic": "الكافرون", "page": "603", "juz": "30"},
    {"id": "110", "name": "An-Nasr", "arabic": "النصر", "page": "603", "juz": "30"},
    {"id": "111", "name": "Al-Masad", "arabic": "المسد", "page": "603", "juz": "30"},
    {"id": "112", "name": "Al-Ikhlas", "arabic": "الإخلاص", "page": "604", "juz": "30"},
    {"id": "113", "name": "Al-Falaq", "arabic": "الفلق", "page": "604", "juz": "30"},
    {"id": "114", "name": "An-Nas", "arabic": "الناس", "page": "604", "juz": "30"},
  ];

  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final filteredSurahs = surahs.where((s) {
      return s['name']!.toLowerCase().contains(_searchQuery.toLowerCase()) || 
             s['id'] == _searchQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Surah Index"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: "Search Surah, ID, or Page...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: isDark ? AppColors.darkSurface : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: filteredSurahs.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final surah = filteredSurahs[index];
          return Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.primaryBrand.withOpacity(0.1)),
              boxShadow: isDark ? [] : [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: AppColors.primaryBrand.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  surah['id']!,
                  style: const TextStyle(color: AppColors.primaryBrand, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                surah['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Row(
                children: [
                  _infoChip("Parah ${surah['juz']}"),
                  const SizedBox(width: 8),
                  _infoChip("Safa ${surah['page']}"),
                ],
              ),
              trailing: Text(
                surah['arabic']!,
                style: AppTheme.arabicStyle(fontSize: 22, isDark: isDark),
              ),
              onTap: () {},
            ),
          ).animate().fadeIn(delay: (index * 50).ms, duration: 400.ms).slideX(begin: 0.1, end: 0);
        },
      ),
    );
  }

  Widget _infoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(text, style: const TextStyle(fontSize: 10, color: Colors.grey)),
    );
  }
}

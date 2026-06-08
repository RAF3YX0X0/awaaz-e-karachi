import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color kCream = Color(0xFFFFF8E1);
const Color kRed = Color(0xFF8B0000);
const Color kBlue = Color(0xFF0033AA);
const Color kGold = Color(0xFFFFB300);
const Color kGreen = Color(0xFF1A5C1A);
const Color kBlack = Color(0xFF111111);
const Color kInk = Color(0xFF2A1207);

final AppState appState = AppState();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme =
        ColorScheme.fromSwatch(
          primarySwatch: Colors.red,
          accentColor: kGold,
          backgroundColor: kCream,
          cardColor: kCream,
          brightness: Brightness.light,
        ).copyWith(
          primary: kRed,
          secondary: kBlue,
          surface: kCream,
          tertiary: kGreen,
          error: const Color(0xFFB71C1C),
        );

    return AppStateScope(
      notifier: appState,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Awaaz-e-Karachi',
        theme: ThemeData(
          useMaterial3: false,
          brightness: Brightness.light,
          fontFamily: 'Georgia',
          scaffoldBackgroundColor: kCream,
          colorScheme: scheme,
          appBarTheme: const AppBarTheme(
            backgroundColor: kRed,
            foregroundColor: kGold,
            elevation: 0,
            centerTitle: true,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: kBlack,
            selectedItemColor: kGold,
            unselectedItemColor: Colors.white70,
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kRed,
              foregroundColor: kGold,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: kBlack, width: 3),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              elevation: 6,
            ),
          ),
          cardTheme: CardThemeData(
            color: kCream,
            shadowColor: kBlack.withOpacity(0.35),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: kBlack, width: 2.5),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFFFF0C2),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: kBlack, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: kBlack, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: kBlue, width: 3),
            ),
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: kInk,
              letterSpacing: 1.2,
            ),
            headlineMedium: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: kInk,
              letterSpacing: 0.9,
            ),
            titleLarge: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: kInk,
              letterSpacing: 0.4,
            ),
            titleMedium: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: kInk,
            ),
            bodyMedium: TextStyle(fontSize: 15, height: 1.35, color: kInk),
            bodySmall: TextStyle(fontSize: 12, color: kInk),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found');
    return scope!.notifier!;
  }
}

class AppState extends ChangeNotifier {
  AppState() {
    _reports = <IssueReport>[
      IssueReport(
        id: '1',
        category: IssueCategory.brokenRoads,
        area: 'Saddar',
        title: 'Broken Road - Saddar',
        description: 'Potholes near Regal Chowk are swallowing bikes whole.',
        status: IssueStatus.pending,
        priority: IssuePriority.red,
        date: DateTime.now().subtract(const Duration(hours: 4)),
        upvotes: 36,
        stillNotFixed: 12,
        comments: const [
          'The rain made it worse last night.',
          'Municipal crew should patch this before rush hour.',
        ],
        district: 'South',
        reporter: 'You',
        anonymous: true,
        mapX: 0.22,
        mapY: 0.35,
      ),
      IssueReport(
        id: '2',
        category: IssueCategory.waterLeak,
        area: 'Clifton',
        title: 'Water Leak - Clifton',
        description: 'A burst line is wasting water near Boat Basin lanes.',
        status: IssueStatus.inProgress,
        priority: IssuePriority.yellow,
        date: DateTime.now().subtract(const Duration(hours: 9)),
        upvotes: 27,
        stillNotFixed: 5,
        comments: const ['Work was started but the road is still wet.'],
        district: 'South',
        reporter: 'Sara',
        anonymous: false,
        mapX: 0.52,
        mapY: 0.26,
      ),
      IssueReport(
        id: '3',
        category: IssueCategory.garbage,
        area: 'Lyari',
        title: 'Massive Garbage Dump',
        description: 'Near NIPA chowrangi, the smell is unbearable.',
        status: IssueStatus.pending,
        priority: IssuePriority.red,
        date: DateTime.now().subtract(const Duration(days: 1)),
        upvotes: 52,
        stillNotFixed: 42,
        comments: const ['Residents have complained for three days.'],
        district: 'East',
        reporter: 'Hassan',
        anonymous: false,
        mapX: 0.35,
        mapY: 0.63,
      ),
      IssueReport(
        id: '4',
        category: IssueCategory.streetLight,
        area: 'Gulshan',
        title: 'Streetlights Out - Gulshan',
        description: 'Chakiwara Road is completely dark after sunset.',
        status: IssueStatus.resolved,
        priority: IssuePriority.green,
        date: DateTime.now().subtract(const Duration(days: 2)),
        upvotes: 18,
        stillNotFixed: 2,
        comments: const ['Resolved by local crew this morning.'],
        district: 'East',
        reporter: 'Amina',
        anonymous: true,
        mapX: 0.63,
        mapY: 0.58,
      ),
      IssueReport(
        id: '5',
        category: IssueCategory.healthHazard,
        area: 'Korangi',
        title: 'Health Hazard - Korangi',
        description: 'Open drain smell is getting stronger near the bus stop.',
        status: IssueStatus.inProgress,
        priority: IssuePriority.red,
        date: DateTime.now().subtract(const Duration(days: 3)),
        upvotes: 41,
        stillNotFixed: 19,
        comments: const ['Medical shop owners are worried about mosquitoes.'],
        district: 'East',
        reporter: 'Bilal',
        anonymous: false,
        mapX: 0.74,
        mapY: 0.71,
      ),
      IssueReport(
        id: '6',
        category: IssueCategory.other,
        area: 'North Karachi',
        title: 'Other Civic Issue - Flyers on poles',
        description: 'Unauthorised posters block important street signs.',
        status: IssueStatus.pending,
        priority: IssuePriority.yellow,
        date: DateTime.now().subtract(const Duration(days: 4)),
        upvotes: 11,
        stillNotFixed: 3,
        comments: const ['The signage is hard to read after they pasted ads.'],
        district: 'North',
        reporter: 'Local user',
        anonymous: true,
        mapX: 0.18,
        mapY: 0.77,
      ),
    ];
  }

  late final List<IssueReport> _reports;
  bool anonymousMode = true;
  bool authorityMode = false;
  int apkDownloadsShown = 128;

  List<IssueReport> get reports => List.unmodifiable(_reports);

  List<IssueReport> get myReports => _reports
      .where((report) => report.reporter == 'You' || report.anonymous)
      .toList(growable: false);

  List<IssueReport> get trendingReports {
    final sorted = _reports.toList(growable: false);
    sorted.sort((a, b) => b.upvotes.compareTo(a.upvotes));
    return sorted;
  }

  int get resolvedThisMonth =>
      _reports.where((report) => report.status == IssueStatus.resolved).length *
      11;

  int get totalReports => _reports.length;

  int get openReports =>
      _reports.where((report) => report.status != IssueStatus.resolved).length;

  int get credibilityScore =>
      87 +
      (_reports
              .where((report) => report.status == IssueStatus.resolved)
              .length *
          2);

  void toggleAnonymousMode(bool value) {
    anonymousMode = value;
    notifyListeners();
  }

  void toggleAuthorityMode(bool value) {
    authorityMode = value;
    notifyListeners();
  }

  void addReport(IssueReport report) {
    _reports.insert(0, report);
    notifyListeners();
  }

  void upvote(String id) {
    final report = _find(id);
    if (report == null) return;
    report.upvotes += 1;
    notifyListeners();
  }

  void markStillNotFixed(String id) {
    final report = _find(id);
    if (report == null) return;
    report.stillNotFixed += 1;
    notifyListeners();
  }

  void updateStatus(String id, IssueStatus status) {
    final report = _find(id);
    if (report == null) return;
    report.status = status;
    notifyListeners();
  }

  void addComment(String id, String comment) {
    final report = _find(id);
    if (report == null || comment.trim().isEmpty) return;
    report.comments = [...report.comments, comment.trim()];
    notifyListeners();
  }

  IssueReport? _find(String id) {
    for (final report in _reports) {
      if (report.id == id) {
        return report;
      }
    }
    return null;
  }
}

class IssueReport {
  IssueReport({
    required this.id,
    required this.category,
    required this.area,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.date,
    required this.upvotes,
    required this.stillNotFixed,
    required this.comments,
    required this.district,
    required this.reporter,
    required this.anonymous,
    required this.mapX,
    required this.mapY,
  });

  final String id;
  final IssueCategory category;
  final String area;
  final String title;
  final String description;
  IssueStatus status;
  IssuePriority priority;
  final DateTime date;
  int upvotes;
  int stillNotFixed;
  List<String> comments;
  final String district;
  final String reporter;
  final bool anonymous;
  final double mapX;
  final double mapY;

  bool get isMine => reporter == 'You' || anonymous;
}

enum IssueCategory {
  brokenRoads,
  garbage,
  waterLeak,
  streetLight,
  healthHazard,
  other,
}

enum IssueStatus { pending, inProgress, resolved }

enum IssuePriority { red, yellow, green }

extension IssueCategoryX on IssueCategory {
  String get englishLabel {
    switch (this) {
      case IssueCategory.brokenRoads:
        return 'Broken Roads';
      case IssueCategory.garbage:
        return 'Garbage';
      case IssueCategory.waterLeak:
        return 'Water Leakage';
      case IssueCategory.streetLight:
        return 'Street Light';
      case IssueCategory.healthHazard:
        return 'Health Hazard';
      case IssueCategory.other:
        return 'Other';
    }
  }

  String get urduLabel {
    switch (this) {
      case IssueCategory.brokenRoads:
        return 'توٹّے ہوئے راستے';
      case IssueCategory.garbage:
        return 'کچرا';
      case IssueCategory.waterLeak:
        return 'پانی کا رِساؤ';
      case IssueCategory.streetLight:
        return 'بتی گل';
      case IssueCategory.healthHazard:
        return 'صحت کا خطرہ';
      case IssueCategory.other:
        return 'کچھ اور';
    }
  }

  String get subtitle {
    switch (this) {
      case IssueCategory.brokenRoads:
        return 'Tootay Huway Raste';
      case IssueCategory.garbage:
        return 'Kachra';
      case IssueCategory.waterLeak:
        return 'Paani Ka Rissao';
      case IssueCategory.streetLight:
        return 'Baati Gul';
      case IssueCategory.healthHazard:
        return 'Sehat Ka Khatra';
      case IssueCategory.other:
        return 'Kuch Aur';
    }
  }

  IconData get icon {
    switch (this) {
      case IssueCategory.brokenRoads:
        return Icons.alt_route_rounded;
      case IssueCategory.garbage:
        return Icons.delete_sweep_rounded;
      case IssueCategory.waterLeak:
        return Icons.water_drop_rounded;
      case IssueCategory.streetLight:
        return Icons.lightbulb_rounded;
      case IssueCategory.healthHazard:
        return Icons.local_hospital_rounded;
      case IssueCategory.other:
        return Icons.dashboard_customize_rounded;
    }
  }

  Color get accent {
    switch (this) {
      case IssueCategory.brokenRoads:
        return kRed;
      case IssueCategory.garbage:
        return kGreen;
      case IssueCategory.waterLeak:
        return kBlue;
      case IssueCategory.streetLight:
        return kGold;
      case IssueCategory.healthHazard:
        return const Color(0xFFC62828);
      case IssueCategory.other:
        return const Color(0xFF6D4C41);
    }
  }
}

extension IssueStatusX on IssueStatus {
  String get label {
    switch (this) {
      case IssueStatus.pending:
        return 'Pending';
      case IssueStatus.inProgress:
        return 'In Progress';
      case IssueStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case IssueStatus.pending:
        return kRed;
      case IssueStatus.inProgress:
        return kBlue;
      case IssueStatus.resolved:
        return kGreen;
    }
  }
}

extension IssuePriorityX on IssuePriority {
  String get label {
    switch (this) {
      case IssuePriority.red:
        return 'RED / Khatarnak';
      case IssuePriority.yellow:
        return 'YELLOW / Darmiyaan';
      case IssuePriority.green:
        return 'GREEN / Aam';
    }
  }

  Color get color {
    switch (this) {
      case IssuePriority.red:
        return kRed;
      case IssuePriority.yellow:
        return kGold;
      case IssuePriority.green:
        return kGreen;
    }
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _frameScale;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..forward();
    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 1, curve: Curves.easeOut),
    );
    _frameScale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _timer = Timer(const Duration(milliseconds: 2300), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const HomeShell()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _SplashBackdrop(),
          Center(
            child: ScaleTransition(
              scale: _frameScale,
              child: TruckFrame(
                fill: const LinearGradient(
                  colors: [Color(0xFF5A0B30), Color(0xFF1B0D49)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderColor: kGold,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _PeacockMark(size: 64),
                      const SizedBox(height: 16),
                      FadeTransition(
                        opacity: _logoOpacity,
                        child: Column(
                          children: const [
                            Text(
                              'AWAAZ-E-\nKARACHI',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: kCream,
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.4,
                                height: 0.95,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'شہر کی آواز بنو',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: kGold,
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Smart Civic Issue Reporting Platform',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final pages = <Widget>[
      MapPage(onOpenIssue: _openIssue),
      FeedPage(onOpenIssue: _openIssue),
      ReportIssuePage(
        onSubmitted: (report) {
          app.addReport(report);
          setState(() => _index = 4);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Report added to your logbook.')),
          );
        },
      ),
      const StatsPage(),
      MyReportsPage(onOpenIssue: _openIssue),
      ProfilePage(onOpenAuthority: _openAuthorityLogin),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) => setState(() => _index = value),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.place_rounded),
            label: 'نقشہ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_fire_department_rounded),
            label: 'Feed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_road_rounded),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'Stats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_rounded),
            label: 'My Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _openIssue(IssueReport report) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IssueDetailPage(reportId: report.id),
      ),
    );
  }

  void _openAuthorityLogin() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AuthorityLoginPage()));
  }
}

class TruckFrame extends StatelessWidget {
  const TruckFrame({
    super.key,
    required this.child,
    this.fill = const Color(0xFFFFF1C4),
    this.borderColor = kBlack,
    this.padding = const EdgeInsets.all(14),
  });

  final Widget child;
  final Color borderColor;
  final EdgeInsets padding;
  final Object fill;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TruckFramePainter(borderColor: borderColor, fill: fill),
      child: Padding(padding: padding, child: child),
    );
  }
}

class _TruckFramePainter extends CustomPainter {
  _TruckFramePainter({required this.borderColor, required this.fill});

  final Color borderColor;
  final Object fill;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(1),
      const Radius.circular(24),
    );
    final paint = Paint();
    if (fill is Color) {
      paint.color = fill as Color;
    } else if (fill is Gradient) {
      paint.shader = (fill as Gradient).createShader(rect);
    } else {
      paint.color = kCream;
    }
    canvas.drawRRect(rrect, paint);

    final border = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawRRect(rrect.deflate(2), border);

    final inner = Paint()
      ..color = kGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRRect(rrect.deflate(10), inner);

    final floral = Paint()..color = kBlue;
    final accent = Paint()..color = kRed;
    final starPath = Path();
    for (var i = 0; i < 8; i++) {
      final dx = 22.0 + i * ((size.width - 44) / 7.0);
      canvas.drawCircle(Offset(dx, 12), 2.8, floral);
      canvas.drawCircle(Offset(dx, size.height - 12), 2.8, accent);
    }
    for (var i = 0; i < 3; i++) {
      final x = 28.0 + i * ((size.width - 56) / 2.0);
      starPath.reset();
      starPath.addPolygon([
        Offset(x, 18),
        Offset(x + 5, 25),
        Offset(x + 13, 25),
        Offset(x + 7, 30),
        Offset(x + 10, 38),
        Offset(x, 33),
        Offset(x - 10, 38),
        Offset(x - 7, 30),
        Offset(x - 13, 25),
        Offset(x - 5, 25),
      ], true);
      canvas.drawPath(starPath, Paint()..color = i.isEven ? kGreen : kGold);
    }
  }

  @override
  bool shouldRepaint(covariant _TruckFramePainter oldDelegate) {
    return oldDelegate.borderColor != borderColor || oldDelegate.fill != fill;
  }
}

class TruckCabHeader extends StatelessWidget {
  const TruckCabHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 122,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _CabPainter())),
          Positioned(
            left: 18,
            right: 18,
            top: 24,
            child: Row(
              children: [
                _CabBadge(
                  child: const Icon(
                    Icons.menu_rounded,
                    color: kCream,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.toUpperCase(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: kGold,
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          height: 0.95,
                          letterSpacing: 1.2,
                          shadows: [
                            Shadow(
                              color: kBlack,
                              offset: Offset(2, 2),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: kCream,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CabPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final gradient = const LinearGradient(
      colors: [Color(0xFF135A1A), Color(0xFF0F3A10)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    final paint = Paint()..shader = gradient.createShader(rect);
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, 20)
      ..quadraticBezierTo(size.width * 0.18, 0, size.width * 0.5, 0)
      ..quadraticBezierTo(size.width * 0.82, 0, size.width, 20)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, paint);

    final border = Paint()
      ..color = kGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawPath(path, border);

    final chain = Paint()
      ..color = kRed
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    for (var i = 0; i < 12; i++) {
      final x = 22.0 + i * ((size.width - 44) / 11.0);
      canvas.drawCircle(Offset(x, size.height - 6), 2.5, chain);
      canvas.drawLine(
        Offset(x, size.height - 2),
        Offset(x, size.height + 6),
        chain,
      );
    }

    final outline = Paint()
      ..color = kBlack
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawPath(path.shift(const Offset(0, 1)), outline);
    canvas.drawCircle(Offset(size.width - 28, 30), 4.8, Paint()..color = kGold);
    canvas.drawCircle(Offset(size.width - 24, 42), 2.5, Paint()..color = kBlue);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CabBadge extends StatelessWidget {
  const _CabBadge({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFA11111),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: kBlack, width: 2.5),
        boxShadow: const [
          BoxShadow(color: Colors.black54, blurRadius: 0, offset: Offset(2, 2)),
        ],
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _SplashBackdrop extends StatelessWidget {
  const _SplashBackdrop();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF660C1A), Color(0xFF21093E), Color(0xFF001F73)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.0, 0.48, 1.0],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _SkylinePainter())),
          const Positioned.fill(
            child: IgnorePointer(
              child: Opacity(opacity: 0.22, child: _PatternWash()),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkylinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final ground = Paint()..color = const Color(0xFF0F3A10).withOpacity(0.95);
    final skyline = Path()
      ..moveTo(0, size.height * 0.8)
      ..lineTo(size.width * 0.08, size.height * 0.72)
      ..lineTo(size.width * 0.16, size.height * 0.75)
      ..lineTo(size.width * 0.23, size.height * 0.68)
      ..lineTo(size.width * 0.29, size.height * 0.73)
      ..lineTo(size.width * 0.36, size.height * 0.66)
      ..lineTo(size.width * 0.45, size.height * 0.7)
      ..lineTo(size.width * 0.53, size.height * 0.62)
      ..lineTo(size.width * 0.61, size.height * 0.7)
      ..lineTo(size.width * 0.72, size.height * 0.64)
      ..lineTo(size.width * 0.81, size.height * 0.69)
      ..lineTo(size.width * 0.91, size.height * 0.63)
      ..lineTo(size.width, size.height * 0.7)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(skyline, ground);

    final moon = Paint()..color = kGold.withOpacity(0.9);
    canvas.drawCircle(Offset(size.width * 0.82, size.height * 0.18), 16, moon);
    for (var i = 0; i < 7; i++) {
      final x = 16.0 + i * 40;
      canvas.drawCircle(
        Offset(x, size.height * 0.52),
        2.8,
        Paint()..color = kGold.withOpacity(0.35),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PatternWash extends StatelessWidget {
  const _PatternWash();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _DiamondPatternPainter());
  }
}

class _DiamondPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    for (var y = 0; y < size.height; y += 24) {
      for (var x = 0; x < size.width; x += 24) {
        final offset = (y ~/ 24).isEven ? 0.0 : 12.0;
        final cx = x + offset;
        final path = Path()
          ..moveTo(cx, y + 5)
          ..lineTo(cx + 5, y + 12)
          ..lineTo(cx, y + 19)
          ..lineTo(cx - 5, y + 12)
          ..close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PeacockMark extends StatelessWidget {
  const _PeacockMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _PeacockPainter()),
    );
  }
}

class _PeacockPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 6);
    final body = Paint()..color = kGold;
    canvas.drawOval(
      Rect.fromCenter(
        center: center,
        width: size.width * 0.18,
        height: size.height * 0.28,
      ),
      body,
    );
    final feathers = [kBlue, kGreen, kGold, kRed, const Color(0xFF009688)];
    for (var i = 0; i < feathers.length; i++) {
      final angle = -math.pi / 2 + (i - 2) * 0.42;
      final featherPaint = Paint()..color = feathers[i];
      final path = Path();
      final start = center + Offset(math.cos(angle) * 6, math.sin(angle) * 6);
      final end = center + Offset(math.cos(angle) * 28, math.sin(angle) * 28);
      path.moveTo(start.dx, start.dy);
      path.quadraticBezierTo(center.dx, center.dy - 28, end.dx, end.dy);
      canvas.drawPath(
        path,
        featherPaint
          ..strokeWidth = 5
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(end, 4, Paint()..color = kCream);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MapPage extends StatelessWidget {
  const MapPage({super.key, required this.onOpenIssue});

  final ValueChanged<IssueReport> onOpenIssue;

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Column(
      children: [
        TruckCabHeader(
          title: 'Awaaz-e-Karachi',
          subtitle: 'Map of civic trouble spots',
          trailing: const _CabBadge(
            child: Icon(Icons.star_rounded, color: kGold, size: 22),
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: TruckFrame(
                    fill: const LinearGradient(
                      colors: [Color(0xFFF8F0D2), Color(0xFFEFD8A0)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderColor: kBlack,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          children: [
                            const Positioned.fill(
                              child: CustomPaint(painter: _KarachiMapPainter()),
                            ),
                            ...app.reports.map((report) {
                              final left = report.mapX * constraints.maxWidth;
                              final top = report.mapY * constraints.maxHeight;
                              return Positioned(
                                left: left - 22,
                                top: top - 22,
                                child: GestureDetector(
                                  onTap: () => onOpenIssue(report),
                                  child: _MapMedallion(report: report),
                                ),
                              );
                            }),
                            Positioned(
                              left: 14,
                              top: 14,
                              child: TruckFrame(
                                fill: const Color(0xFFD9C57A),
                                borderColor: kBlue,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'TAZA KHABAR',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        color: kRed,
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Recent civic trouble on the streets.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  12,
                                  12,
                                  12,
                                  10,
                                ),
                                child: TruckFrame(
                                  fill: const Color(0xFFFFF2C8),
                                  borderColor: kBlack,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          const Expanded(
                                            child: Text(
                                              'Taza Khabar / Live Reports',
                                              style: TextStyle(
                                                fontSize: 17,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                          ),
                                          DecoratedButton(
                                            label: 'REPORT!',
                                            icon: Icons.campaign_rounded,
                                            fill: kRed,
                                            onPressed: () {},
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 124,
                                        child: ListView.separated(
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context, index) {
                                            final report = app.reports[index];
                                            return SizedBox(
                                              width: 250,
                                              child: ReportPreviewCard(
                                                report: report,
                                                onTap: () =>
                                                    onOpenIssue(report),
                                              ),
                                            );
                                          },
                                          separatorBuilder: (_, __) =>
                                              const SizedBox(width: 10),
                                          itemCount: app.reports.length,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _KarachiMapPainter extends CustomPainter {
  const _KarachiMapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = const Color(0xFFFFF8E1);
    canvas.drawRect(Offset.zero & size, background);
    final road = Paint()
      ..color = const Color(0xFFE4C45F)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;
    final lane = Paint()
      ..color = const Color(0xFFD8B13C)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    final green = Paint()..color = const Color(0xFFB6D89A).withOpacity(0.45);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.06,
          size.height * 0.08,
          size.width * 0.28,
          size.height * 0.18,
        ),
        const Radius.circular(24),
      ),
      green,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.62,
          size.height * 0.12,
          size.width * 0.22,
          size.height * 0.15,
        ),
        const Radius.circular(24),
      ),
      green,
    );
    _drawRoad(
      canvas,
      road,
      lane,
      Offset(size.width * 0.02, size.height * 0.18),
      Offset(size.width * 0.98, size.height * 0.82),
    );
    _drawRoad(
      canvas,
      road,
      lane,
      Offset(size.width * 0.08, size.height * 0.72),
      Offset(size.width * 0.94, size.height * 0.25),
    );
    _drawRoad(
      canvas,
      road,
      lane,
      Offset(size.width * 0.12, size.height * 0.34),
      Offset(size.width * 0.8, size.height * 0.34),
    );
    _drawRoad(
      canvas,
      road,
      lane,
      Offset(size.width * 0.14, size.height * 0.12),
      Offset(size.width * 0.18, size.height * 0.94),
    );
    _drawRoad(
      canvas,
      road,
      lane,
      Offset(size.width * 0.4, size.height * 0.06),
      Offset(size.width * 0.62, size.height * 0.94),
    );

    final labels = [
      ('Saddar', size.width * 0.14, size.height * 0.63),
      ('Clifton', size.width * 0.58, size.height * 0.2),
      ('Lyari', size.width * 0.35, size.height * 0.52),
      ('Korangi', size.width * 0.76, size.height * 0.75),
      ('Gulshan', size.width * 0.46, size.height * 0.28),
    ];
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(
          text: label.$1,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF254C7B),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, Offset(label.$2, label.$3));
    }
  }

  void _drawRoad(
    Canvas canvas,
    Paint road,
    Paint lane,
    Offset start,
    Offset end,
  ) {
    canvas.drawLine(start, end, road);
    const steps = 12;
    for (var i = 0; i < steps; i++) {
      final t = i / (steps - 1);
      final dx = lerpDouble(start.dx, end.dx, t);
      final dy = lerpDouble(start.dy, end.dy, t);
      canvas.drawLine(Offset(dx - 4, dy), Offset(dx + 4, dy), lane);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapMedallion extends StatelessWidget {
  const _MapMedallion({required this.report});

  final IssueReport report;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: report.category.accent,
        border: Border.all(color: kBlack, width: 3),
        boxShadow: const [
          BoxShadow(color: Colors.black45, offset: Offset(2, 2)),
        ],
      ),
      child: Icon(report.category.icon, color: kCream, size: 22),
    );
  }
}

class ReportPreviewCard extends StatelessWidget {
  const ReportPreviewCard({
    super.key,
    required this.report,
    required this.onTap,
  });

  final IssueReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TruckFrame(
        fill: const Color(0xFFFDF0C0),
        borderColor: report.category.accent,
        child: Row(
          children: [
            Container(
              width: 54,
              height: 90,
              decoration: BoxDecoration(
                color: report.category.accent.withOpacity(0.16),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: kBlack, width: 2),
              ),
              child: Icon(
                report.category.icon,
                color: report.category.accent,
                size: 30,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    report.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    report.area,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _Pill(
                        label: report.status.label,
                        color: report.status.color,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${report.upvotes} upvotes',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeedPage extends StatelessWidget {
  const FeedPage({super.key, required this.onOpenIssue});

  final ValueChanged<IssueReport> onOpenIssue;

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Column(
      children: [
        TruckCabHeader(
          title: 'Trending Issues',
          subtitle: 'Top-voted trouble across Karachi',
          trailing: const _CabBadge(
            child: Icon(
              Icons.local_fire_department_rounded,
              color: kGold,
              size: 22,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            itemBuilder: (context, index) {
              final report = app.trendingReports[index];
              return TrendingIssueCard(
                report: report,
                onOpen: () => onOpenIssue(report),
                onUpvote: () => app.upvote(report.id),
                onStillNotFixed: () => app.markStillNotFixed(report.id),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemCount: app.trendingReports.length,
          ),
        ),
      ],
    );
  }
}

class TrendingIssueCard extends StatelessWidget {
  const TrendingIssueCard({
    super.key,
    required this.report,
    required this.onOpen,
    required this.onUpvote,
    required this.onStillNotFixed,
  });

  final IssueReport report;
  final VoidCallback onOpen;
  final VoidCallback onUpvote;
  final VoidCallback onStillNotFixed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onOpen,
      child: TruckFrame(
        fill: const Color(0xFFFDF0C0),
        borderColor: report.category.accent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TruckFrame(
                    fill: report.category.accent,
                    borderColor: kBlack,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Text(
                      report.area,
                      style: const TextStyle(
                        color: kCream,
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TruckFrame(
                  fill: kRed,
                  borderColor: kBlack,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Text(
                    'Still Not Fixed: ${report.stillNotFixed}',
                    style: const TextStyle(
                      color: kCream,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: report.category.accent.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: kBlack, width: 2),
                  ),
                  child: Icon(
                    report.category.icon,
                    size: 42,
                    color: report.category.accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report.title.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        report.description,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _Pill(
                            label: report.status.label,
                            color: report.status.color,
                          ),
                          _Pill(
                            label: report.priority.label,
                            color: report.priority.color,
                          ),
                          _Pill(
                            label: '${report.upvotes} votes',
                            color: kGreen,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DecoratedButton(
                    label: 'Upvote',
                    icon: Icons.flash_on_rounded,
                    fill: kGold,
                    onPressed: onUpvote,
                    textColor: kBlack,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DecoratedButton(
                    label: 'Not Fixed',
                    icon: Icons.flag_rounded,
                    fill: kRed,
                    onPressed: onStillNotFixed,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ReportIssuePage extends StatefulWidget {
  const ReportIssuePage({super.key, required this.onSubmitted});

  final ValueChanged<IssueReport> onSubmitted;

  @override
  State<ReportIssuePage> createState() => _ReportIssuePageState();
}

class _ReportIssuePageState extends State<ReportIssuePage> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _locationController = TextEditingController(
    text: 'Karachi, Sindh',
  );
  bool _urduMode = false;
  IssueCategory _selectedCategory = IssueCategory.brokenRoads;
  IssuePriority _priority = IssuePriority.red;
  bool _photoAttached = false;
  final List<String> _draftPhotos = ['Add Photo'];

  @override
  void dispose() {
    _descriptionController.dispose();
    _titleController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final textDirection = _urduMode ? TextDirection.rtl : TextDirection.ltr;
    return Column(
      children: [
        TruckCabHeader(
          title: 'Naya Masla (New Issue)',
          subtitle: 'Paint your civic complaint in Karachi colors',
          trailing: const _CabBadge(
            child: Icon(Icons.edit_road_rounded, color: kGold, size: 22),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TruckFrame(
                  fill: const Color(0xFFFFF2C8),
                  borderColor: kBlue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Choose category / Category',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          FilterChip(
                            selected: _urduMode,
                            selectedColor: kGold,
                            checkmarkColor: kBlack,
                            label: Text(_urduMode ? 'اردو' : 'EN'),
                            onSelected: (value) =>
                                setState(() => _urduMode = value),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 1.05,
                        children: IssueCategory.values
                            .map((category) {
                              final selected = category == _selectedCategory;
                              return CategoryTile(
                                category: category,
                                selected: selected,
                                onTap: () => setState(
                                  () => _selectedCategory = category,
                                ),
                                textDirection: textDirection,
                              );
                            })
                            .toList(growable: false),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TruckFrame(
                  fill: const Color(0xFFFDF0C0),
                  borderColor: kRed,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'GPS Location / Mawjooda Muqaam',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: kRed,
                            foregroundColor: kGold,
                            child: Icon(Icons.place_rounded),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _locationController,
                              textDirection: textDirection,
                              decoration: const InputDecoration(
                                labelText: 'Auto-detected location',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: DecoratedButton(
                          label: 'Pin Drop',
                          icon: Icons.my_location_rounded,
                          fill: kBlue,
                          onPressed: () {
                            setState(() {
                              _locationController.text = 'Latifabad, Karachi';
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('GPS location locked for demo.'),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TruckFrame(
                  fill: const Color(0xFFFDF0C0),
                  borderColor: kGreen,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Photo strip / Tasveer',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 110,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final label = _draftPhotos[index];
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _photoAttached = true),
                              child: _PolaroidFrame(
                                label: label,
                                filled: _photoAttached && index == 0,
                              ),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemCount: _draftPhotos.length,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TruckFrame(
                  fill: const Color(0xFFFDF0C0),
                  borderColor: kBlack,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Issue title',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _titleController,
                        textDirection: textDirection,
                        decoration: const InputDecoration(
                          hintText:
                              'Broken road, overflowing drain, or streetlight outage',
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Description / Wazahat',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _descriptionController,
                        textDirection: textDirection,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          hintText:
                              'Describe what happened, where it is, and why it matters.',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TruckFrame(
                  fill: const Color(0xFFFFF2C8),
                  borderColor: _priority.color,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Priority / Ahmiyat',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: IssuePriority.values
                            .map((priority) {
                              final selected = priority == _priority;
                              return ChoiceChip(
                                label: Text(priority.label),
                                selected: selected,
                                selectedColor: priority.color,
                                labelStyle: TextStyle(
                                  color: selected ? kCream : kInk,
                                  fontWeight: FontWeight.w900,
                                ),
                                onSelected: (_) =>
                                    setState(() => _priority = priority),
                              );
                            })
                            .toList(growable: false),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: DecoratedButton(
                    label: 'REPORT!',
                    icon: Icons.campaign_rounded,
                    fill: kRed,
                    onPressed: () {
                      final newReport = IssueReport(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        category: _selectedCategory,
                        area: _locationController.text.trim().isEmpty
                            ? 'Karachi'
                            : _locationController.text.trim(),
                        title: _titleController.text.trim().isEmpty
                            ? '${_selectedCategory.englishLabel} - New'
                            : _titleController.text.trim(),
                        description: _descriptionController.text.trim().isEmpty
                            ? 'A new civic issue was submitted.'
                            : _descriptionController.text.trim(),
                        status: IssueStatus.pending,
                        priority: _priority,
                        date: DateTime.now(),
                        upvotes: 0,
                        stillNotFixed: 0,
                        comments: const [],
                        district: 'Karachi',
                        reporter: app.anonymousMode ? 'Anonymous' : 'You',
                        anonymous: app.anonymousMode,
                        mapX: 0.48,
                        mapY: 0.52,
                      );
                      widget.onSubmitted(newReport);
                      _titleController.clear();
                      _descriptionController.clear();
                      setState(() {
                        _priority = IssuePriority.red;
                        _selectedCategory = IssueCategory.brokenRoads;
                        _photoAttached = false;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Drafts stay on this screen while you type, so you can finish the report later.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
    required this.textDirection,
  });

  final IssueCategory category;
  final bool selected;
  final VoidCallback onTap;
  final TextDirection textDirection;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected
              ? category.accent.withOpacity(0.2)
              : const Color(0xFFFFF4D0),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? category.accent : kBlack,
            width: 3,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 0,
              offset: Offset(2, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: category.accent,
              child: Icon(category.icon, color: kCream, size: 30),
            ),
            const SizedBox(height: 10),
            Text(
              category.englishLabel.toUpperCase(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              category.urduLabel,
              textDirection: textDirection,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: category.accent,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PolaroidFrame extends StatelessWidget {
  const _PolaroidFrame({required this.label, required this.filled});

  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 106,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBlack, width: 2.5),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 0, offset: Offset(2, 2)),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: filled
                    ? const LinearGradient(
                        colors: [kBlue, kGreen],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : const LinearGradient(
                        colors: [Color(0xFFE0D19A), Color(0xFFF8EFCF)],
                      ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kBlack, width: 1.5),
              ),
              child: Center(
                child: Icon(
                  filled
                      ? Icons.check_rounded
                      : Icons.add_photo_alternate_rounded,
                  color: filled ? kCream : kBlack,
                  size: 30,
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final categoryCounts = <IssueCategory, int>{
      for (final category in IssueCategory.values)
        category: app.reports
            .where((report) => report.category == category)
            .length,
    };
    final districtCounts = <String, int>{
      'North Karachi': 5,
      'South': 7,
      'East': 8,
      'West': 4,
      'Central': 6,
    };
    final maxCount = math.max(
      1,
      categoryCounts.values.fold<int>(0, (a, b) => math.max(a, b)),
    );
    return Column(
      children: [
        TruckCabHeader(
          title: 'City Dashboard',
          subtitle: 'Truck-dash style civic analytics',
          trailing: const _CabBadge(
            child: Icon(Icons.analytics_rounded, color: kGold, size: 22),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            children: [
              Row(
                children: [
                  Expanded(
                    child: MetricDial(
                      value: app.resolvedThisMonth,
                      label: 'Resolved this month',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TruckFrame(
                      fill: const Color(0xFFFFF0C2),
                      borderColor: kBlue,
                      child: Column(
                        children: [
                          const Text(
                            'Total issues',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${app.totalReports}',
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              color: kRed,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'vs last year: +18%',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kBlack,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Top issues',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...IssueCategory.values.map((category) {
                      final count = categoryCounts[category] ?? 0;
                      final width = count / maxCount;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 80,
                              child: Text(
                                category.subtitle,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                height: 22,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1F1A14),
                                  borderRadius: BorderRadius.circular(2),
                                  border: Border.all(color: kBlack, width: 1.5),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: width == 0 ? 0.03 : width,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: category.accent,
                                      border: Border.all(
                                        color: kBlack,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kRed,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Area breakdown',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: districtCounts.entries
                          .map((entry) {
                            final fill = entry.key.contains('South')
                                ? kRed
                                : entry.key.contains('East')
                                ? kBlue
                                : entry.key.contains('West')
                                ? kGreen
                                : kGold;
                            return TruckFrame(
                              fill: fill,
                              borderColor: kBlack,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Text(
                                '${entry.key}  ${entry.value}',
                                style: TextStyle(
                                  color: fill == kGold ? kBlack : kCream,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            );
                          })
                          .toList(growable: false),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MetricDial extends StatelessWidget {
  const MetricDial({super.key, required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TruckFrame(
      fill: const Color(0xFFFFF0C2),
      borderColor: kGreen,
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 120,
            height: 120,
            child: CustomPaint(
              painter: _DialPainter(value: value),
              child: Center(
                child: Text(
                  '$value',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: kInk,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({required this.value});

  final int value;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 8;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..color = kBlack;
    canvas.drawCircle(center, radius, paint);
    final sweep = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [kGreen, kGold, kRed],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi * 0.9,
      math.pi * 1.8,
      false,
      sweep,
    );
    final needle = Paint()
      ..color = kRed
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final angle = -math.pi * 0.75 + (value % 180) / 180 * math.pi * 1.5;
    canvas.drawLine(
      center,
      center +
          Offset(
            math.cos(angle) * (radius - 18),
            math.sin(angle) * (radius - 18),
          ),
      needle,
    );
    canvas.drawCircle(center, 6, Paint()..color = kBlack);
  }

  @override
  bool shouldRepaint(covariant _DialPainter oldDelegate) =>
      oldDelegate.value != value;
}

class MyReportsPage extends StatelessWidget {
  const MyReportsPage({super.key, required this.onOpenIssue});

  final ValueChanged<IssueReport> onOpenIssue;

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Column(
      children: [
        TruckCabHeader(
          title: 'My Reports',
          subtitle: 'Logbook-style record of your civic actions',
          trailing: const _CabBadge(
            child: Icon(Icons.receipt_long_rounded, color: kGold, size: 22),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              RouteBoardChip(label: 'Saddar'),
              RouteBoardChip(label: 'Clifton'),
              RouteBoardChip(label: 'Korangi'),
              RouteBoardChip(label: 'North Karachi'),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            itemBuilder: (context, index) {
              final report = app.myReports[index % app.myReports.length];
              return LogbookCard(
                report: report,
                onTap: () => onOpenIssue(report),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemCount: math.max(1, app.myReports.length),
          ),
        ),
      ],
    );
  }
}

class RouteBoardChip extends StatelessWidget {
  const RouteBoardChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return TruckFrame(
      fill: const Color(0xFFD9C57A),
      borderColor: kBlack,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class LogbookCard extends StatelessWidget {
  const LogbookCard({super.key, required this.report, required this.onTap});

  final IssueReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TruckFrame(
        fill: const Color(0xFFFDF0C0),
        borderColor: report.category.accent,
        child: Row(
          children: [
            Container(
              width: 78,
              height: 88,
              decoration: BoxDecoration(
                color: report.category.accent,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: kBlack, width: 2),
              ),
              child: Icon(report.category.icon, color: kCream, size: 42),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    report.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    report.date.toLocal().toString().split('.').first,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _Pill(
                        label: report.status.label,
                        color: report.status.color,
                      ),
                      const SizedBox(width: 8),
                      _Pill(label: '${report.upvotes} upvotes', color: kGold),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onOpenAuthority});

  final VoidCallback onOpenAuthority;

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Column(
      children: [
        TruckCabHeader(
          title: 'Profile',
          subtitle: 'Anonymous mode, credibility, and APK demo',
          trailing: const _CabBadge(
            child: Icon(Icons.person_rounded, color: kGold, size: 22),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            children: [
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kBlue,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ghost mode / Masked identity',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: app.anonymousMode,
                      onChanged: app.toggleAnonymousMode,
                      title: const Text(
                        'Anonymous report mode',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      subtitle: const Text(
                        'Your name stays hidden on civic complaints.',
                      ),
                      secondary: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: kRed,
                          shape: BoxShape.circle,
                          border: Border.all(color: kBlack, width: 2),
                        ),
                        child: const Icon(
                          Icons.visibility_off_rounded,
                          color: kGold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kGold,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Credibility score',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: kGold, size: 34),
                        const SizedBox(width: 10),
                        Text(
                          '${app.credibilityScore}',
                          style: const TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            color: kRed,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Star ratting on the windshield. Keep reporting to raise it.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kGreen,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Report history',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${app.totalReports} reports on record',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${app.openReports} still active, ${app.resolvedThisMonth} resolved this month',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TruckFrame(
                fill: const Color(0xFFFDF0C0),
                borderColor: kBlack,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Download APK demo',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'This presentation screen simulates an APK download so you can demo the release flow on any Android phone without needing a hosted file.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const ApkDownloadCard(),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              DecoratedButton(
                label: 'Authority / NGO Login',
                icon: Icons.verified_user_rounded,
                fill: kBlue,
                onPressed: onOpenAuthority,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ApkDownloadCard extends StatefulWidget {
  const ApkDownloadCard({super.key});

  @override
  State<ApkDownloadCard> createState() => _ApkDownloadCardState();
}

class _ApkDownloadCardState extends State<ApkDownloadCard> {
  double _progress = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final downloading = _progress > 0 && _progress < 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: DecoratedButton(
                label: downloading ? 'Downloading APK...' : 'Download APK',
                icon: Icons.download_rounded,
                fill: kRed,
                onPressed: downloading
                    ? null
                    : () {
                        setState(() => _progress = 0.02);
                        _timer?.cancel();
                        _timer = Timer.periodic(
                          const Duration(milliseconds: 70),
                          (timer) {
                            setState(() {
                              _progress = (_progress + 0.03).clamp(0, 1);
                              if (_progress >= 1) {
                                timer.cancel();
                                app.apkDownloadsShown += 1;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Awaaz-e-Karachi.apk ready for sharing.',
                                    ),
                                  ),
                                );
                              }
                            });
                          },
                        );
                      },
              ),
            ),
            const SizedBox(width: 10),
            TruckFrame(
              fill: kGold,
              borderColor: kBlack,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Text(
                '${app.apkDownloadsShown} demos',
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TruckFrame(
          fill: const Color(0xFFFFF8E1),
          borderColor: kGreen,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.archive_rounded, color: kBlue),
                  const SizedBox(width: 8),
                  Text(
                    'Awaaz-e-Karachi.apk',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: _progress == 0 ? null : _progress,
                minHeight: 12,
                backgroundColor: const Color(0xFFE7D9AA),
                valueColor: const AlwaysStoppedAnimation<Color>(kBlue),
                borderRadius: BorderRadius.circular(99),
              ),
              const SizedBox(height: 6),
              Text(
                _progress == 0
                    ? 'Tap download to simulate an APK pull.'
                    : _progress >= 1
                    ? 'Download complete. Install on any Android phone.'
                    : 'Downloading ${(_progress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AuthorityLoginPage extends StatefulWidget {
  const AuthorityLoginPage({super.key});

  @override
  State<AuthorityLoginPage> createState() => _AuthorityLoginPageState();
}

class _AuthorityLoginPageState extends State<AuthorityLoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          children: [
            TruckCabHeader(
              title: 'Authority Login',
              subtitle: 'Checkpoint dispatch board',
              trailing: const _CabBadge(
                child: Icon(Icons.security_rounded, color: kGold, size: 22),
              ),
            ),
            TruckFrame(
              fill: const Color(0xFFFDF0C0),
              borderColor: kBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enter dispatch credentials',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _usernameController,
                    decoration: const InputDecoration(labelText: 'Username'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password'),
                  ),
                  const SizedBox(height: 12),
                  DecoratedButton(
                    label: 'Enter Dispatch Board',
                    icon: Icons.login_rounded,
                    fill: kGreen,
                    onPressed: () {
                      app.toggleAuthorityMode(true);
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const AuthorityDashboardPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AuthorityDashboardPage extends StatelessWidget {
  const AuthorityDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TruckCabHeader(
              title: 'Dispatch Board',
              subtitle: 'Authority / NGO issue handling',
              trailing: const _CabBadge(
                child: Icon(Icons.traffic_rounded, color: kGold, size: 22),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                itemBuilder: (context, index) {
                  final report = app.reports[index];
                  return TruckFrame(
                    fill: const Color(0xFFFDF0C0),
                    borderColor: report.status.color,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                report.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            _Pill(
                              label: report.status.label,
                              color: report.status.color,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          report.description,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DecoratedButton(
                                label: 'In Progress',
                                icon: Icons.sticky_note_2_rounded,
                                fill: kBlue,
                                onPressed: () => app.updateStatus(
                                  report.id,
                                  IssueStatus.inProgress,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: DecoratedButton(
                                label: 'Resolved',
                                icon: Icons.check_circle_rounded,
                                fill: kGreen,
                                onPressed: () => app.updateStatus(
                                  report.id,
                                  IssueStatus.resolved,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: app.reports.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IssueDetailPage extends StatefulWidget {
  const IssueDetailPage({super.key, required this.reportId});

  final String reportId;

  @override
  State<IssueDetailPage> createState() => _IssueDetailPageState();
}

class _IssueDetailPageState extends State<IssueDetailPage> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final report = app.reports.firstWhere(
      (item) => item.id == widget.reportId,
      orElse: () => app.reports.first,
    );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          children: [
            TruckCabHeader(
              title: 'Issue Detail',
              subtitle: 'Milestone signpost and community votes',
              trailing: const _CabBadge(
                child: Icon(Icons.info_rounded, color: kGold, size: 22),
              ),
            ),
            TruckFrame(
              fill: const Color(0xFFFDF0C0),
              borderColor: report.category.accent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: LinearGradient(
                        colors: [
                          report.category.accent,
                          report.category.accent.withOpacity(0.5),
                          kGold,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: kBlack, width: 2),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _DecorativePhotoPainter(),
                          ),
                        ),
                        Center(
                          child: Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),
                              shape: BoxShape.circle,
                              border: Border.all(color: kCream, width: 4),
                            ),
                            child: Icon(
                              report.category.icon,
                              color: kCream,
                              size: 56,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    report.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    report.description,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  StatusSignpost(current: report.status),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DecoratedButton(
                          label: 'Upvote',
                          icon: Icons.thumb_up_rounded,
                          fill: kGold,
                          textColor: kBlack,
                          onPressed: () => app.upvote(report.id),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DecoratedButton(
                          label: 'Still Not Fixed',
                          icon: Icons.warning_amber_rounded,
                          fill: kRed,
                          onPressed: () => app.markStillNotFixed(report.id),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TruckFrame(
                    fill: const Color(0xFFFFF0C2),
                    borderColor: kBlue,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Location map snippet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 150,
                          child: CustomPaint(painter: _KarachiMapPainter()),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TruckFrame(
                    fill: const Color(0xFFFDF0C0),
                    borderColor: kGreen,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Comments',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 10),
                        for (final comment in report.comments) ...[
                          Text(
                            comment,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(color: kBlack, thickness: 1.2),
                        ],
                        TextField(
                          controller: _commentController,
                          decoration: const InputDecoration(
                            hintText: 'Add community note',
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: DecoratedButton(
                            label: 'Send',
                            icon: Icons.send_rounded,
                            fill: kBlue,
                            onPressed: () {
                              app.addComment(
                                report.id,
                                _commentController.text,
                              );
                              _commentController.clear();
                            },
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
    );
  }
}

class StatusSignpost extends StatelessWidget {
  const StatusSignpost({super.key, required this.current});

  final IssueStatus current;

  @override
  Widget build(BuildContext context) {
    final steps = [
      IssueStatus.pending,
      IssueStatus.inProgress,
      IssueStatus.resolved,
    ];
    return TruckFrame(
      fill: const Color(0xFFFFF0C2),
      borderColor: kBlack,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Status milepost',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          Row(
            children: steps
                .asMap()
                .entries
                .map((entry) {
                  final status = entry.value;
                  final active =
                      steps.indexOf(status) <= steps.indexOf(current);
                  return Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: active
                                ? status.color
                                : const Color(0xFF9C9C9C),
                            shape: BoxShape.circle,
                            border: Border.all(color: kBlack, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                color: kCream,
                                fontWeight: FontWeight.w900,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          status.label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ],
      ),
    );
  }
}

class DecoratedButton extends StatelessWidget {
  const DecoratedButton({
    super.key,
    required this.label,
    required this.icon,
    required this.fill,
    required this.onPressed,
    this.textColor = kCream,
  });

  final String label;
  final IconData icon;
  final Color fill;
  final VoidCallback? onPressed;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: fill,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: kBlack, width: 2.8),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w900,
          letterSpacing: 0.6,
        ),
        elevation: 5,
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: kBlack, width: 1.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color == kGold ? kBlack : kCream,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _DecorativePhotoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shimmer = Paint()..color = Colors.white.withOpacity(0.15);
    for (var i = 0; i < 7; i++) {
      final x = 14.0 + i * (size.width - 28) / 6;
      canvas.drawCircle(Offset(x, 18 + (i.isEven ? 0 : 8)), 4, shimmer);
    }
    final path = Path();
    for (var i = 0; i <= 6; i++) {
      final x = i / 6 * size.width;
      final y = size.height * (0.35 + math.sin(i / 6 * math.pi) * 0.14);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, Paint()..color = Colors.white.withOpacity(0.08));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

double lerpDouble(double a, double b, double t) => a + (b - a) * t;

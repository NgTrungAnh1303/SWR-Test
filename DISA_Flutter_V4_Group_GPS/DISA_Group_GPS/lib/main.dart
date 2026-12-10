import 'package:flutter/material.dart';

import 'group_trip.dart';
import 'travel_ui.dart';

void main() => runApp(const DisaApp());
const green = Color(0xff087F70);
const accents = [
  Color(0xff087F70),
  Color(0xff4263EB),
  Color(0xff9C36B5),
  Color(0xffE67700),
  Color(0xffD6336C),
  Color(0xff1971C2),
];
Color roleColor(String role) => switch (role) {
  'Admin' => const Color(0xff3454B4),
  'Manager' => const Color(0xff7543A6),
  'Partner' => const Color(0xffBD641B),
  _ => ocean,
};
String roleLabel(String role) => switch (role) {
  'Admin' => 'Quản trị hệ thống',
  'Manager' => 'Quản lý nội dung',
  'Partner' => 'Đối tác kinh doanh',
  _ => 'Khách du lịch',
};

class HeroPanel extends StatelessWidget {
  final String role, title, subtitle, detail;
  const HeroPanel({
    super.key,
    required this.role,
    required this.title,
    required this.subtitle,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xff102556), roleColor(role)],
              ),
            ),
            child: role == 'Traveler'
                ? LandmarkPhoto(
                    landmarks.first,
                    fullSize: true,
                    excludeFromSemantics: true,
                  )
                : null,
          ),
        ),
        const Positioned.fill(
          child: DecoratedBox(decoration: BoxDecoration(gradient: photoShade)),
        ),
        Padding(
          padding: const EdgeInsets.all(30),
          child: TravelReveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  roleLabel(role),
                  style: const TextStyle(
                    color: Color(0xffffdb76),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 33,
                    fontWeight: FontWeight.w800,
                    height: 1.12,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 9),
                Text(subtitle, style: const TextStyle(color: Colors.white)),
                const SizedBox(height: 12),
                Text(
                  detail,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class Metric extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const Metric(this.label, this.value, this.icon, this.color, {super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: muted)),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -.5,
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

const accounts = {
  'customer@gmail.com': 'Traveler',
  'adminsystem@gmail.com': 'Admin',
  'managersystem@gmail.com': 'Manager',
  'partner@gmail.com': 'Partner',
};
final store = DemoStore();

class DemoStore extends ChangeNotifier {
  final trips = <Map<String, String>>[];
  final groups = <String>[];
  final places = <String>[
    'Bảo tàng Chứng tích Chiến tranh',
    'Bưu điện Thành phố',
    'Phố đi bộ Nguyễn Huệ',
  ];
  final vouchers = <Map<String, String>>[
    {'name': 'Giảm 20% cà phê', 'code': 'DISA20', 'status': 'Có sẵn'},
    {'name': 'Giảm 50.000đ ăn uống', 'code': 'DISA50', 'status': 'Có sẵn'},
  ];
  final requests = <Map<String, String>>[
    {'name': 'Cập nhật địa điểm Cafe Xanh', 'status': 'Chờ duyệt'},
  ];
  final partners = <Map<String, String>>[
    {'name': 'Cafe Xanh', 'status': 'Chờ duyệt'},
    {'name': 'Saigon Tour', 'status': 'Đã duyệt'},
  ];
  final users = accounts.keys
      .map((e) => {'name': e, 'status': 'Hoạt động', 'role': accounts[e]!})
      .toList();
  final profiles = <String, String>{};
  int points = 500;
  bool maintenance = false;
  void change(VoidCallback f) {
    f();
    notifyListeners();
  }
}

class DisaApp extends StatelessWidget {
  const DisaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'DISA Smart Travel',
    theme: ThemeData(
      useMaterial3: true,
      fontFamily: 'Be Vietnam Pro',
      colorScheme: ColorScheme.fromSeed(
        seedColor: ocean,
        primary: ocean,
        secondary: sky,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: canvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        toolbarHeight: 66,
        foregroundColor: ink,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: ocean,
          fontSize: 18,
          fontWeight: FontWeight.w800,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shadowColor: const Color(0x1f08289b),
        surfaceTintColor: Colors.transparent,
        margin: const EdgeInsets.all(0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: line),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ocean, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    ),
    home: const Login(),
  );
}

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final email = TextEditingController(), pass = TextEditingController();
  bool hide = true;
  String error = '';
  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  void login() {
    final e = email.text.trim().toLowerCase();
    if (accounts.containsKey(e) &&
        pass.text == '123456789' &&
        store.users.any((u) => u['name'] == e && u['status'] == 'Hoạt động')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Dashboard(email: e)),
      );
    } else {
      setState(
        () => error =
            'Tài khoản hoặc mật khẩu không hợp lệ, hoặc tài khoản đã bị khóa.',
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      titleSpacing: pageGutter(MediaQuery.sizeOf(context).width),
      title: const DisaWordmark(),
    ),
    body: SafeArea(
      top: false,
      child: LayoutBuilder(
        builder: (context, bounds) {
          final gutter = pageGutter(bounds.maxWidth);
          final form = _loginForm();
          const hero = TravelHero(title: 'Khám phá theo cách của bạn');
          return ListView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(0),
            padding: EdgeInsets.fromLTRB(gutter, 26, gutter, 38),
            children: [
              if (bounds.maxWidth >= 980)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 17, child: hero),
                    const SizedBox(width: 22),
                    Expanded(flex: 10, child: form),
                  ],
                )
              else ...[
                hero,
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.center,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: form,
                  ),
                ),
              ],
              const SizedBox(height: 32),
              const TravelReveal(child: LandscapeMarquee()),
            ],
          );
        },
      ),
    ),
  );

  Widget _loginForm() => TravelReveal(
    child: Container(
      constraints: const BoxConstraints(minHeight: 500),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: line),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0e08289b),
            blurRadius: 28,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Chào mừng trở lại',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Đăng nhập để tiếp tục hành trình.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: pass,
            obscureText: hide,
            onSubmitted: (_) => login(),
            decoration: InputDecoration(
              labelText: 'Mật khẩu',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () => setState(() => hide = !hide),
                icon: Icon(hide ? Icons.visibility : Icons.visibility_off),
              ),
            ),
          ),
          if (error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(error, style: const TextStyle(color: Colors.red)),
            ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: login,
            style: FilledButton.styleFrom(minimumSize: const Size(0, 46)),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Đăng nhập'),
          ),
          const SizedBox(height: 26),
          const Text(
            'Tài khoản demo',
            style: TextStyle(fontWeight: FontWeight.bold, color: ink),
          ),
          const SizedBox(height: 6),
          const Text('Chọn vai trò để điền nhanh thông tin.'),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, size) {
              const gap = 8.0;
              final chipWidth = size.maxWidth >= 242
                  ? (size.maxWidth - gap) / 2
                  : size.maxWidth;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final account in accounts.entries)
                    SizedBox(
                      width: chipWidth,
                      child: ActionChip(
                        avatar: Icon(
                          Icons.person_outline_rounded,
                          color: roleColor(account.value),
                          size: 17,
                        ),
                        backgroundColor: roleColor(
                          account.value,
                        ).withValues(alpha: .07),
                        label: Text(account.value),
                        side: const BorderSide(color: line),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        onPressed: () {
                          email.text = account.key;
                          pass.text = '123456789';
                          setState(() => error = '');
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    ),
  );
}

class Dashboard extends StatelessWidget {
  final String email;
  const Dashboard({super.key, required this.email});
  String get role => accounts[email]!;
  List<(String, IconData, String)> get menu => switch (role) {
    'Traveler' => [
      ('Lập kế hoạch', Icons.map_outlined, 'plan'),
      ('Lịch sử chuyến đi', Icons.history, 'trips'),
      ('Chuyến đi nhóm', Icons.groups, 'groups'),
      ('Khám phá địa điểm', Icons.place_outlined, 'places'),
      ('Voucher', Icons.local_offer_outlined, 'vouchers'),
      ('Thuyết minh', Icons.headphones, 'voice'),
    ],
    'Admin' => [
      ('Tài khoản & phân quyền', Icons.manage_accounts, 'users'),
      ('Phê duyệt đối tác', Icons.handshake, 'partners'),
      ('Báo cáo & thống kê', Icons.bar_chart, 'stats'),
      ('Cấu hình hệ thống', Icons.settings, 'settings'),
    ],
    'Manager' => [
      ('Danh sách chờ kiểm duyệt', Icons.pending_actions, 'review'),
      ('Giám sát đối tác', Icons.monitor_heart, 'partners'),
      ('Kết quả kiểm duyệt', Icons.fact_check, 'results'),
    ],
    _ => [
      ('Quản lý địa điểm', Icons.place, 'places'),
      ('Quản lý voucher', Icons.local_offer, 'vouchers'),
      ('Gửi nội dung kiểm duyệt', Icons.send, 'submit'),
      ('Xác nhận voucher', Icons.qr_code_scanner, 'confirm'),
      ('Lịch sử & thống kê voucher', Icons.history, 'usage'),
      ('Kết quả phê duyệt', Icons.fact_check, 'results'),
    ],
  };
  void open(BuildContext c, String key, String name) => Navigator.push(
    c,
    MaterialPageRoute(
      builder: (_) => key == 'groups'
          ? GroupTripPage(
              displayName: store.profiles[email] ?? 'Traveler',
              trips: List<Map<String, String>>.from(store.trips),
            )
          : Feature(email: email, kind: key, title: name),
    ),
  );
  List<Metric> get metrics => switch (role) {
    'Traveler' => [
      Metric('Điểm thưởng', '${store.points}', Icons.stars, green),
      Metric('Chuyến đi', '${store.trips.length}', Icons.luggage, accents[1]),
    ],
    'Admin' => [
      Metric('Tài khoản', '${store.users.length}', Icons.people, accents[1]),
      Metric(
        'Đối tác chờ duyệt',
        '${store.partners.where((p) => p['status'] == 'Chờ duyệt').length}',
        Icons.handshake,
        accents[3],
      ),
    ],
    'Manager' => [
      Metric(
        'Chờ kiểm duyệt',
        '${store.requests.where((r) => r['status'] == 'Chờ duyệt').length}',
        Icons.pending_actions,
        accents[2],
      ),
      Metric(
        'Đã duyệt',
        '${store.requests.where((r) => r['status'] == 'Đã duyệt').length}',
        Icons.check_circle,
        green,
      ),
    ],
    _ => [
      Metric(
        'Voucher',
        '${store.vouchers.length}',
        Icons.local_offer,
        accents[3],
      ),
      Metric(
        'Đã sử dụng',
        '${store.vouchers.where((v) => v['status'] == 'Đã sử dụng').length}',
        Icons.verified,
        green,
      ),
    ],
  };
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: _dashboardHeader(context),
    body: ListenableBuilder(
      listenable: store,
      builder: (context, _) => LayoutBuilder(
        builder: (context, bounds) {
          final gutter = pageGutter(bounds.maxWidth);
          return ListView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(0),
            padding: EdgeInsets.fromLTRB(gutter, 24, gutter, 48),
            children: [
              if (role == 'Traveler')
                TravelHero(
                  caption: roleLabel(role),
                  title: 'Xin chào, ${store.profiles[email] ?? role}!',
                  subtitle: email,
                  detail: 'Khám phá hành trình mới',
                )
              else
                HeroPanel(
                  role: role,
                  title: 'Xin chào, ${store.profiles[email] ?? role}!',
                  subtitle: email,
                  detail: 'Trung tâm điều hành DISA',
                ),
              const SizedBox(height: 20),
              TravelReveal(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: metrics[0]),
                    const SizedBox(width: 14),
                    Expanded(child: metrics[1]),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const _SectionTitle('Khám phá chức năng'),
              const SizedBox(height: 15),
              LayoutBuilder(
                builder: (context, size) {
                  const gap = 14.0;
                  final columns = size.maxWidth >= 760
                      ? 3
                      : size.maxWidth >= 430
                      ? 2
                      : 1;
                  final width = (size.maxWidth - (columns - 1) * gap) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final (index, item) in menu.indexed)
                        SizedBox(
                          width: width,
                          child: TravelReveal(
                            order: index,
                            child: _menuCard(context, item),
                          ),
                        ),
                    ],
                  );
                },
              ),
              if (role == 'Traveler') ...[
                const SizedBox(height: 37),
                const _SectionTitle('Khám phá Việt Nam'),
                const SizedBox(height: 15),
                LandmarkGrid(
                  cards: [
                    for (final place in landmarks)
                      LandmarkCard(
                        place: place,
                        onTap: () =>
                            open(context, 'places', 'Khám phá địa điểm'),
                      ),
                  ],
                ),
                const SizedBox(height: 33),
                const TravelReveal(child: LandscapeMarquee()),
              ],
            ],
          );
        },
      ),
    ),
  );

  PreferredSizeWidget _dashboardHeader(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final gutter = pageGutter(width);
    final showMenuLinks =
        width >= 1230 && MediaQuery.textScalerOf(context).scale(12) <= 13.5;
    return AppBar(
      titleSpacing: gutter,
      title: DisaWordmark(compact: width < 415),
      actions: [
        if (showMenuLinks)
          for (final item in menu)
            TravelNavLink(
              item.$1,
              onPressed: () => open(context, item.$3, item.$1),
            )
        else
          PopupMenuButton<(String, IconData, String)>(
            tooltip: 'Khám phá chức năng',
            icon: const Icon(Icons.menu_rounded),
            onSelected: (item) => open(context, item.$3, item.$1),
            itemBuilder: (context) => [
              for (final item in menu)
                PopupMenuItem(
                  value: item,
                  child: Row(
                    children: [
                      Icon(item.$2, color: ocean, size: 19),
                      const SizedBox(width: 12),
                      Flexible(child: Text(item.$1)),
                    ],
                  ),
                ),
            ],
          ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Hồ sơ',
          onPressed: () => open(context, 'profile', 'Hồ sơ cá nhân'),
          icon: const Icon(Icons.account_circle_outlined),
        ),
        IconButton(
          tooltip: 'Đăng xuất',
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const Login()),
            (_) => false,
          ),
          icon: const Icon(Icons.logout),
        ),
        SizedBox(width: gutter),
      ],
    );
  }

  Widget _menuCard(BuildContext context, (String, IconData, String) item) =>
      Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => open(context, item.$3, item.$1),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 92),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xffEDF3FF),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(item.$2, color: ocean, size: 23),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      item.$1,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_outward_rounded,
                    color: muted,
                    size: 17,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      label,
      style: const TextStyle(
        color: ink,
        fontSize: 26,
        height: 1.2,
        letterSpacing: -.75,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class Feature extends StatefulWidget {
  final String email, kind, title;
  const Feature({
    super.key,
    required this.email,
    required this.kind,
    required this.title,
  });
  @override
  State<Feature> createState() => _FeatureState();
}

class _FeatureState extends State<Feature> {
  String get role => accounts[widget.email]!;
  String get kind => widget.kind;
  void msg(String s) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));
  Future<String?> ask(String title, String label, {String initial = ''}) async {
    final c = TextEditingController(text: initial);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: c,
          autofocus: true,
          decoration: InputDecoration(labelText: label),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, c.text.trim()),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    c.dispose();
    return result;
  }

  Widget tile(
    String title,
    String sub, {
    Widget? trailing,
    VoidCallback? onTap,
  }) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: roleColor(role).withValues(alpha: .10),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Icon(
          switch (kind) {
            'places' => Icons.place_outlined,
            'vouchers' => Icons.local_offer_outlined,
            'users' => Icons.person_outline,
            'partners' => Icons.handshake_outlined,
            'review' || 'results' => Icons.fact_check_outlined,
            'trips' || 'plan' => Icons.map_outlined,
            _ => Icons.article_outlined,
          },
          color: roleColor(role),
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700, color: ink),
      ),
      subtitle: Text(sub),
      trailing: trailing,
      onTap: onTap,
    ),
  );
  Widget action(String title, VoidCallback f) => FilledButton.icon(
    onPressed: f,
    icon: const Icon(Icons.add),
    label: Text(title),
  );
  Future<void> addTrip() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => const PlanPage()),
    );
    if (result != null) store.change(() => store.trips.add(result));
  }

  void openGroup({Map<String, String>? trip}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GroupTripPage(
          displayName: store.profiles[widget.email] ?? 'Traveler',
          trips: List<Map<String, String>>.from(store.trips),
          initialTrip: trip,
        ),
      ),
    );
  }

  List<Widget> content() {
    switch (kind) {
      case 'plan':
      case 'trips':
        return [
          action('Tạo lịch trình mới', addTrip),
          if (store.trips.isNotEmpty)
            OutlinedButton.icon(
              onPressed: () => openGroup(trip: store.trips.last),
              icon: const Icon(Icons.groups),
              label: const Text('Tạo nhóm từ lịch trình gần nhất'),
            ),
          if (store.trips.isEmpty)
            const Text('Chưa có chuyến đi. Hãy tạo lịch trình mới.'),
          ...store.trips.map(
            (t) => tile(
              t['name']!,
              t['detail']!,
              onTap: () => showDialog(
                context: context,
                builder: (c) => AlertDialog(
                  title: Text(t['name']!),
                  content: Text(t['detail']!),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: const Text('Đóng'),
                    ),
                  ],
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () async {
                  final s = await ask(
                    'Chỉnh sửa lịch trình',
                    'Nội dung',
                    initial: t['detail']!,
                  );
                  if (s != null && s.isNotEmpty) {
                    store.change(() => t['detail'] = s);
                  }
                },
              ),
            ),
          ),
        ];
      case 'groups':
        return [
          FilledButton.icon(
            icon: const Icon(Icons.location_on),
            label: const Text('Mở nhóm du lịch & GPS'),
            onPressed: () => openGroup(),
          ),
        ];
      case 'places':
        return [
          if (role == 'Traveler')
            LandmarkGrid(
              cards: landmarks
                  .map(
                    (p) => LandmarkCard(
                      place: p,
                      onTap: () => showDialog(
                        context: context,
                        builder: (c) => AlertDialog(
                          title: Text(p.name),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 160,
                                width: double.infinity,
                                child: LandmarkPhoto(p),
                              ),
                              const SizedBox(height: 12),
                              Text(p.region),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(c),
                              child: const Text('Đóng'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          if (role == 'Partner')
            action('Thêm địa điểm', () async {
              final s = await ask('Địa điểm mới', 'Tên địa điểm');
              if (s != null && s.isNotEmpty) {
                store.change(() => store.places.add(s));
              }
            }),
          ...store.places.asMap().entries.map(
            (e) => tile(
              e.value,
              'TP. Hồ Chí Minh • Khoảng cách mẫu 2 km • 28°C',
              trailing: role == 'Partner'
                  ? IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        final s = await ask(
                          'Sửa địa điểm',
                          'Tên',
                          initial: e.value,
                        );
                        if (s != null && s.isNotEmpty) {
                          store.change(() => store.places[e.key] = s);
                        }
                      },
                    )
                  : null,
              onTap: () => msg('Thông tin địa điểm minh họa: ${e.value}'),
            ),
          ),
        ];
      case 'vouchers':
        return [
          if (role == 'Traveler') Text('Điểm thưởng: ${store.points}'),
          if (role == 'Partner')
            action('Thêm voucher', () async {
              final s = await ask('Voucher mới', 'Tên ưu đãi');
              if (s != null && s.isNotEmpty) {
                store.change(
                  () => store.vouchers.add({
                    'name': s,
                    'code': 'DISA${100 + store.vouchers.length}',
                    'status': 'Có sẵn',
                  }),
                );
              }
            }),
          ...store.vouchers.map(
            (v) => tile(
              v['name']!,
              '${v['code']} • ${v['status']}',
              trailing: role == 'Traveler'
                  ? TextButton(
                      onPressed: () {
                        if (v['status'] == 'Có sẵn' && store.points >= 100) {
                          store.change(() {
                            store.points -= 100;
                            v['status'] = 'Đã đổi';
                          });
                          msg('Đổi voucher thành công');
                        } else if (v['status'] == 'Đã đổi') {
                          showDialog(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: const Text('Mã sử dụng voucher'),
                              content: SelectableText(v['code']!),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(c),
                                  child: const Text('Đóng'),
                                ),
                              ],
                            ),
                          );
                        } else {
                          msg('Voucher không khả dụng hoặc không đủ điểm');
                        }
                      },
                      child: Text(
                        v['status'] == 'Đã đổi' ? 'Sử dụng' : 'Đổi 100điểm',
                      ),
                    )
                  : IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        final s = await ask(
                          'Sửa voucher',
                          'Tên ưu đãi',
                          initial: v['name']!,
                        );
                        if (s != null && s.isNotEmpty) {
                          store.change(() => v['name'] = s);
                        }
                      },
                    ),
            ),
          ),
        ];
      case 'confirm':
        return [
          const Text('Nhập mã voucher đã được Traveler đổi.'),
          action('Nhập mã xác nhận', () async {
            final s = await ask('Xác nhận sử dụng', 'Mã voucher');
            if (s == null) return;
            final matches = store.vouchers.where(
              (v) => v['code'] == s.toUpperCase() && v['status'] == 'Đã đổi',
            );
            if (matches.isEmpty) {
              msg('Mã không hợp lệ hoặc đã sử dụng');
              return;
            }
            store.change(() => matches.first['status'] = 'Đã sử dụng');
            msg('Xác nhận thành công');
          }),
        ];
      case 'usage':
        return [
          Text(
            'Đã sử dụng: ${store.vouchers.where((v) => v['status'] == 'Đã sử dụng').length}',
          ),
          ...store.vouchers
              .where((v) => v['status'] == 'Đã sử dụng')
              .map((v) => tile(v['name']!, v['code']!)),
        ];
      case 'submit':
        return [
          action('Gửi nội dung mới', () async {
            final s = await ask('Gửi kiểm duyệt', 'Nội dung');
            if (s != null && s.isNotEmpty) {
              store.change(
                () => store.requests.add({'name': s, 'status': 'Chờ duyệt'}),
              );
              msg('Đã gửi kiểm duyệt');
            }
          }),
        ];
      case 'review':
      case 'results':
        return [
          ...store.requests
              .where(
                (r) => kind == 'review' ? r['status'] == 'Chờ duyệt' : true,
              )
              .map(
                (r) => tile(
                  r['name']!,
                  r['status']!,
                  onTap: () => showDialog(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: const Text('Chi tiết nội dung'),
                      content: Text(r['name']!),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(c),
                          child: const Text('Đóng'),
                        ),
                        if (kind == 'review')
                          ...['Từ chối', 'Đã duyệt'].map(
                            (s) => TextButton(
                              onPressed: () {
                                store.change(() => r['status'] = s);
                                Navigator.pop(c);
                              },
                              child: Text(s),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
        ];
      case 'partners':
        return [
          ...store.partners.map(
            (p) => tile(
              p['name']!,
              p['status']!,
              trailing: role == 'Admin' && p['status'] == 'Chờ duyệt'
                  ? TextButton(
                      onPressed: () =>
                          store.change(() => p['status'] = 'Đã duyệt'),
                      child: const Text('Duyệt'),
                    )
                  : null,
            ),
          ),
        ];
      case 'users':
        return [
          ...store.users.map(
            (u) => tile(
              u['name']!,
              '${u['role']} • ${u['status']}',
              trailing: u['name'] == widget.email
                  ? null
                  : Switch(
                      value: u['status'] == 'Hoạt động',
                      onChanged: (b) => store.change(
                        () => u['status'] = b ? 'Hoạt động' : 'Đã khóa',
                      ),
                    ),
            ),
          ),
        ];
      case 'stats':
        return [
          tile('Tài khoản', '${store.users.length}'),
          tile('Chuyến đi', '${store.trips.length}'),
          tile('Đối tác', '${store.partners.length}'),
          tile(
            'Voucher đã dùng',
            '${store.vouchers.where((v) => v['status'] == 'Đã sử dụng').length}',
          ),
        ];
      case 'settings':
        return [
          SwitchListTile(
            title: const Text('Chế độ bảo trì (mô phỏng)'),
            value: store.maintenance,
            onChanged: (b) => store.change(() => store.maintenance = b),
          ),
        ];
      case 'voice':
        return [
          const Text(
            'Bản demo nội dung thuyết minh; chưa tích hợp dịch vụ giọng nói.',
          ),
          ...store.places.map(
            (p) => tile(
              p,
              'Xem lời thuyết minh',
              trailing: const Icon(Icons.article),
              onTap: () => showDialog(
                context: context,
                builder: (c) => AlertDialog(
                  title: Text(p),
                  content: Text(
                    'Chào mừng bạn đến với $p. Hãy khám phá văn hóa và lịch sử địa phương.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: const Text('Đóng'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ];
      case 'profile':
        return [
          const Icon(Icons.account_circle, size: 90, color: green),
          tile('Email', widget.email),
          tile('Vai trò', role),
          tile('Tên hiển thị', store.profiles[widget.email] ?? role),
          action('Cập nhật hồ sơ', () async {
            final s = await ask(
              'Hồ sơ',
              'Tên hiển thị',
              initial: store.profiles[widget.email] ?? role,
            );
            if (s != null && s.isNotEmpty) {
              store.change(() => store.profiles[widget.email] = s);
            }
          }),
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: ListenableBuilder(
      listenable: store,
      builder: (c, _) => ListView(
        padding: EdgeInsets.fromLTRB(
          pageGutter(MediaQuery.sizeOf(c).width, maxWidth: 1080),
          20,
          pageGutter(MediaQuery.sizeOf(c).width, maxWidth: 1080),
          32,
        ),
        children: [
          HeroPanel(
            role: role,
            title: widget.title,
            subtitle: roleLabel(role),
            detail: 'DISA • Smart Travel Planner',
          ),
          const SizedBox(height: 18),
          ...content().map(
            (w) =>
                Padding(padding: const EdgeInsets.only(bottom: 12), child: w),
          ),
        ],
      ),
    ),
  );
}

class PlanPage extends StatefulWidget {
  const PlanPage({super.key});
  @override
  State<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends State<PlanPage> {
  final dest = TextEditingController(text: 'TP. Hồ Chí Minh'),
      budget = TextEditingController(text: '2000000'),
      days = TextEditingController(text: '2'),
      pref = TextEditingController(text: 'Văn hóa, ẩm thực');
  String result = '';
  @override
  void dispose() {
    dest.dispose();
    budget.dispose();
    days.dispose();
    pref.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Lập kế hoạch du lịch')),
    body: ListView(
      padding: EdgeInsets.fromLTRB(
        pageGutter(MediaQuery.sizeOf(context).width, maxWidth: 780),
        20,
        pageGutter(MediaQuery.sizeOf(context).width, maxWidth: 780),
        32,
      ),
      children: [
        const HeroPanel(
          role: 'Traveler',
          title: 'Hành trình của bạn',
          subtitle: 'Chọn điểm đến và sở thích',
          detail: 'Lịch trình cá nhân hóa • Demo',
        ),
        const SizedBox(height: 20),
        for (final pair in [
          (dest, 'Điểm đến'),
          (budget, 'Ngân sách (VNĐ)'),
          (days, 'Số ngày'),
          (pref, 'Sở thích'),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: pair.$1,
              decoration: InputDecoration(labelText: pair.$2),
            ),
          ),
        FilledButton(
          onPressed: () {
            final n = int.tryParse(days.text);
            if (dest.text.trim().isEmpty ||
                n == null ||
                n < 1 ||
                n > 30 ||
                (int.tryParse(budget.text) ?? 0) <= 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Nhập điểm đến, ngân sách hợp lệ và số ngày từ 1–30',
                  ),
                ),
              );
              return;
            }
            setState(
              () => result =
                  'Ngân sách: ${budget.text} VNĐ\nSở thích: ${pref.text}\n${List.generate(n, (i) => 'Ngày ${i + 1}: ${dest.text} – khám phá địa điểm, ăn uống, nghỉ ngơi').join('\n')}',
            );
          },
          child: const Text('Tạo lịch trình đề xuất'),
        ),
        if (result.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text(
            'Lịch trình mẫu',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(result),
          const Text(
            'Thời tiết và khoảng cách: dữ liệu minh họa, không phải API trực tiếp.',
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, {'name': dest.text, 'detail': result}),
            child: const Text('Lưu lịch trình'),
          ),
        ],
      ],
    ),
  );
}

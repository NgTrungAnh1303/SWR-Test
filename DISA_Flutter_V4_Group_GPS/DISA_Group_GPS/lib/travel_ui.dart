import 'dart:math' as math;

import 'package:flutter/material.dart';

const ocean = Color(0xff08289B);
const sky = Color(0xff168BFF);
const sun = Color(0xffFFB703);
const ink = Color(0xff0F172A);
const muted = Color(0xff53647D);
const canvas = Color(0xffF5F7FA);
const line = Color(0xffE2E9F3);

const travelWidth = 1240.0;

double pageGutter(double width, {double maxWidth = travelWidth}) =>
    math.max(width >= 700 ? 28.0 : 16.0, (width - maxWidth) / 2);

Duration travelDuration(BuildContext context, int milliseconds) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : Duration(milliseconds: milliseconds);

class DisaWordmark extends StatelessWidget {
  const DisaWordmark({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [ocean, Color(0xff235AE4)]),
          borderRadius: BorderRadius.circular(13),
        ),
        child: const Icon(
          Icons.explore_outlined,
          size: 23,
          color: Colors.white,
        ),
      ),
      const SizedBox(width: 9),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'DISA',
            style: TextStyle(
              color: ocean,
              fontSize: 23,
              height: 1.02,
              letterSpacing: .4,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (!compact)
            const Text(
              'SMART TRAVEL PLANNER',
              style: TextStyle(
                color: muted,
                fontSize: 8,
                letterSpacing: .8,
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    ],
  );
}

class TravelNavLink extends StatefulWidget {
  const TravelNavLink(this.label, {super.key, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<TravelNavLink> createState() => _TravelNavLinkState();
}

class _TravelNavLinkState extends State<TravelNavLink> {
  final states = WidgetStatesController();

  @override
  void dispose() {
    states.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: widget.onPressed,
    statesController: states,
    style: TextButton.styleFrom(
      foregroundColor: ink,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      minimumSize: const Size(0, 48),
      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
    ),
    child: ValueListenableBuilder(
      valueListenable: states,
      builder: (context, value, _) {
        final highlighted =
            value.contains(WidgetState.hovered) ||
            value.contains(WidgetState.focused) ||
            value.contains(WidgetState.pressed);
        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                widget.label,
                style: TextStyle(color: highlighted ? ocean : ink),
              ),
            ),
            AnimatedScale(
              scale: highlighted ? 1 : 0,
              duration: travelDuration(context, 180),
              child: Container(
                width: 25,
                height: 2,
                decoration: BoxDecoration(
                  color: sky,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

typedef Landmark = ({String name, String region, String image});

const landmarks = <Landmark>[
  (name: 'Vịnh Hạ Long', region: 'Quảng Ninh', image: 'ha-long'),
  (name: 'Phố cổ Hội An', region: 'Đà Nẵng', image: 'hoi-an'),
  (name: 'Cầu Vàng', region: 'Đà Nẵng', image: 'cau-vang'),
  (name: 'Tràng An', region: 'Ninh Bình', image: 'trang-an'),
  (name: 'Ruộng bậc thang Sa Pa', region: 'Lào Cai', image: 'sa-pa'),
  (name: 'Thác Bản Giốc', region: 'Cao Bằng', image: 'ban-gioc'),
  (name: 'Hang Sơn Đoòng', region: 'Phong Nha – Kẻ Bàng', image: 'son-doong'),
  (name: 'Ngọ Môn', region: 'Đại Nội Huế', image: 'ngo-mon'),
  (name: 'Thung lũng Lìm Mông', region: 'Mù Cang Chải', image: 'mu-cang-chai'),
  (name: 'Vịnh Lăng Cô', region: 'Huế', image: 'lang-co'),
  (name: 'Ga Đà Lạt', region: 'Lâm Đồng', image: 'ga-da-lat'),
  (name: 'Đồi cát Mũi Né', region: 'Phan Thiết', image: 'mui-ne'),
  (
    name: 'Động Thiên Đường',
    region: 'Phong Nha – Kẻ Bàng',
    image: 'thien-duong',
  ),
  (name: 'Thánh địa Mỹ Sơn', region: 'Duy Xuyên', image: 'my-son'),
  (name: 'Chùa Thiên Mụ', region: 'Huế', image: 'thien-mu'),
  (name: 'Dinh thự họ Vương', region: 'Đồng Văn', image: 'dinh-ho-vuong'),
];

AssetImage _landmarkImage(Landmark place, {bool fullSize = false}) =>
    AssetImage('assets/travel/${place.image}${fullSize ? '' : '-small'}.webp');

class LandmarkPhoto extends StatelessWidget {
  const LandmarkPhoto(
    this.place, {
    super.key,
    this.fullSize = false,
    this.excludeFromSemantics = false,
  });

  final Landmark place;
  final bool fullSize;
  final bool excludeFromSemantics;

  @override
  Widget build(BuildContext context) => Image(
    image: _landmarkImage(place, fullSize: fullSize),
    fit: BoxFit.cover,
    width: double.infinity,
    height: double.infinity,
    semanticLabel: place.name,
    excludeFromSemantics: excludeFromSemantics,
    errorBuilder: (_, _, _) => const ColoredBox(color: ocean),
  );
}

const photoShade = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [Color(0xe007193d), Color(0x75091636), Color(0x10122345)],
  stops: [0, .51, 1],
);

class TravelReveal extends StatelessWidget {
  const TravelReveal({super.key, required this.child, this.order = 0});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 480 + 65 * order),
      curve: Interval(order * .065, 1, curve: Curves.easeOutCubic),
      child: child,
      builder: (context, progress, child) => Opacity(
        opacity: progress,
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - progress)),
          child: child,
        ),
      ),
    );
  }
}

class TravelHero extends StatefulWidget {
  const TravelHero({
    super.key,
    required this.title,
    this.subtitle,
    this.detail,
    this.caption,
    this.initialIndex = 0,
  });

  final String title;
  final String? subtitle;
  final String? detail;
  final String? caption;
  final int initialIndex;

  @override
  State<TravelHero> createState() => _TravelHeroState();
}

class _TravelHeroState extends State<TravelHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController motion;
  late int current;
  int? outgoing;
  double outgoingProgress = 0;
  bool paused = false;
  bool reduced = false;

  @override
  void initState() {
    super.initState();
    current = widget.initialIndex;
    motion = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4800),
    )..addStatusListener(_advanceWhenComplete);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final wasReduced = reduced;
    reduced = MediaQuery.disableAnimationsOf(context);
    if (reduced) {
      motion.stop();
      outgoing = null;
    } else if (!paused && !motion.isAnimating) {
      motion.forward(from: wasReduced ? 0 : null);
    }
    _preloadNeighbor();
  }

  void _preloadNeighbor() {
    if (!reduced && !paused) {
      precacheImage(
        _landmarkImage(
          landmarks[(current + 1) % landmarks.length],
          fullSize: true,
        ),
        context,
      );
    }
  }

  void _advanceWhenComplete(AnimationStatus status) {
    if (status == AnimationStatus.completed && !paused && !reduced) {
      _shift(1);
    }
  }

  void _shift(int step) {
    setState(() {
      outgoing = paused || reduced ? null : current;
      outgoingProgress = motion.value;
      current = (current + step) % landmarks.length;
    });
    if (reduced || paused) {
      motion.value = 0;
    } else {
      motion.forward(from: 0);
    }
    _preloadNeighbor();
  }

  void _toggleMotion() {
    setState(() => paused = !paused);
    if (paused) {
      // Complete any fade immediately and keep the current image still.
      motion.stop();
      outgoing = null;
    } else {
      motion.forward(from: motion.value >= 1 ? 0 : null);
      _preloadNeighbor();
    }
  }

  @override
  void dispose() {
    motion.dispose();
    super.dispose();
  }

  Widget _scene() {
    final currentPhoto = LandmarkPhoto(
      landmarks[current],
      fullSize: true,
      excludeFromSemantics: true,
    );
    final previous = outgoing;
    final previousPhoto = previous == null
        ? null
        : LandmarkPhoto(
            landmarks[previous],
            fullSize: true,
            excludeFromSemantics: true,
          );

    Widget scaled(Widget photo, int index, double progress) => Transform.scale(
      scale: reduced ? 1 : 1.065 + .085 * progress,
      alignment: index.isEven ? Alignment.centerRight : Alignment.centerLeft,
      child: photo,
    );

    final scroll = Scrollable.maybeOf(context)?.position;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([motion, scroll]),
        child: currentPhoto,
        builder: (context, child) {
          final progress = motion.value;
          final fade = previousPhoto == null
              ? 1.0
              : Curves.easeInOut.transform(
                  (progress / .21).clamp(0, 1).toDouble(),
                );
          final drift = reduced || paused || scroll == null
              ? 0.0
              : scroll.pixels.clamp(0, 200) * .04;
          return Transform.translate(
            offset: Offset(0, drift),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (previousPhoto != null && fade < 1)
                  scaled(previousPhoto, previous!, outgoingProgress),
                Opacity(
                  opacity: fade,
                  child: scaled(child!, current, reduced ? 0 : progress),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      final wide = size.maxWidth >= 650;
      final pad = wide ? 44.0 : 22.0;
      final desktop = MediaQuery.sizeOf(context).width >= 980;
      final textScale = MediaQuery.textScalerOf(context).scale(1);
      final place = landmarks[current];

      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight:
                (desktop
                    ? 500.0
                    : wide
                    ? 450.0
                    : 350.0) +
                math.max(0, textScale - 1) * 120,
          ),
          child: Stack(
            children: [
              Positioned.fill(child: _scene()),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: photoShade),
                ),
              ),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.center,
                      colors: [Color(0xc9081838), Color(0x00081838)],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  pad,
                  wide ? 78 : 50,
                  pad,
                  wide ? 114 : 105,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 610),
                  child: TravelReveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.caption case final caption?) ...[
                          _HeroCaption(caption),
                          const SizedBox(height: 18),
                        ] else ...[
                          Container(
                            width: 42,
                            height: 4,
                            decoration: BoxDecoration(
                              color: sun,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                        Text(
                          widget.title,
                          style: TextStyle(
                            fontSize: wide ? 58 : 36,
                            height: 1.10,
                            letterSpacing: wide ? -2.7 : -1.4,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (widget.subtitle case final subtitle?) ...[
                          const SizedBox(height: 14),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: .9),
                              fontSize: wide ? 16 : 14,
                            ),
                          ),
                        ],
                        if (widget.detail case final detail?) ...[
                          const SizedBox(height: 13),
                          Text(
                            detail,
                            style: TextStyle(
                              color: const Color(0xffffdb76),
                              fontSize: wide ? 18 : 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: pad,
                right: pad,
                bottom: wide ? 24 : 16,
                child: Row(
                  children: [
                    const Icon(Icons.place_outlined, color: sun, size: 20),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        wide ? '${place.name}, ${place.region}' : place.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (wide)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Semantics(
                          label: 'Ảnh ${current + 1} trên ${landmarks.length}',
                          excludeSemantics: true,
                          child: Text(
                            '${current + 1} / ${landmarks.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    _HeroControl(
                      tooltip: 'Ảnh trước',
                      icon: Icons.chevron_left,
                      onPressed: () => _shift(-1),
                    ),
                    if (!reduced)
                      _HeroControl(
                        tooltip: paused ? 'Phát ảnh tự động' : 'Tạm dừng ảnh',
                        icon: paused
                            ? Icons.play_arrow_rounded
                            : Icons.pause_rounded,
                        onPressed: _toggleMotion,
                      ),
                    _HeroControl(
                      tooltip: 'Ảnh tiếp theo',
                      icon: Icons.chevron_right,
                      onPressed: () => _shift(1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _HeroCaption extends StatelessWidget {
  const _HeroCaption(this.caption);
  final String caption;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
    decoration: BoxDecoration(
      color: const Color(0x50273e5a),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white38),
    ),
    child: Text(
      caption,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _HeroControl extends StatelessWidget {
  const _HeroControl({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4),
    child: IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 21),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(42),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0x68101D36),
        side: const BorderSide(color: Colors.white38),
        hoverColor: const Color(0x3967A0EE),
      ),
    ),
  );
}

class LandscapeMarquee extends StatefulWidget {
  const LandscapeMarquee({super.key});

  @override
  State<LandscapeMarquee> createState() => _LandscapeMarqueeState();
}

class _LandscapeMarqueeState extends State<LandscapeMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController motion;
  bool hovered = false;
  bool touching = false;
  bool paused = false;
  bool reduced = false;

  @override
  void initState() {
    super.initState();
    motion = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 8800 * landmarks.length),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    reduced = MediaQuery.disableAnimationsOf(context);
    _updateMotion();
  }

  void _updateMotion() {
    if (hovered || touching || paused || reduced) {
      motion.stop();
    } else if (!motion.isAnimating) {
      motion.repeat();
    }
  }

  @override
  void dispose() {
    motion.dispose();
    super.dispose();
  }

  Widget _row(double width, double height) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final place in landmarks)
        Padding(
          padding: const EdgeInsets.only(right: 14),
          child: SizedBox(
            width: width,
            height: height,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: LandmarkPhoto(place, excludeFromSemantics: true),
            ),
          ),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      final width = math.max(185.0, size.maxWidth * .243);
      final height = width * .55;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Việt Nam qua từng khung hình',
                  style: TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                    letterSpacing: -.6,
                  ),
                ),
              ),
              if (!reduced)
                IconButton(
                  tooltip: paused ? 'Phát dải ảnh' : 'Tạm dừng dải ảnh',
                  icon: Icon(
                    paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                  ),
                  onPressed: () {
                    setState(() => paused = !paused);
                    _updateMotion();
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (reduced)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: _row(width, height),
            )
          else
            MouseRegion(
              onEnter: (_) {
                hovered = true;
                _updateMotion();
              },
              onExit: (_) {
                hovered = false;
                _updateMotion();
              },
              child: Listener(
                onPointerDown: (_) {
                  touching = true;
                  _updateMotion();
                },
                onPointerUp: (_) {
                  touching = false;
                  _updateMotion();
                },
                onPointerCancel: (_) {
                  touching = false;
                  _updateMotion();
                },
                child: ClipRect(
                  child: SizedBox(
                    height: height,
                    child: RepaintBoundary(
                      child: OverflowBox(
                        alignment: Alignment.centerLeft,
                        maxWidth: double.infinity,
                        child: AnimatedBuilder(
                          animation: motion,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _row(width, height),
                              _row(width, height),
                            ],
                          ),
                          builder: (context, child) => Transform.translate(
                            offset: Offset(
                              -motion.value * landmarks.length * (width + 14),
                              0,
                            ),
                            child: child,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

class LandmarkCard extends StatefulWidget {
  const LandmarkCard({super.key, required this.place, required this.onTap});

  final Landmark place;
  final VoidCallback onTap;

  @override
  State<LandmarkCard> createState() => _LandmarkCardState();
}

class _LandmarkCardState extends State<LandmarkCard> {
  bool hovered = false;
  bool focused = false;

  @override
  Widget build(BuildContext context) {
    final emphasized = hovered || focused;
    final moving = !MediaQuery.disableAnimationsOf(context);
    final duration = travelDuration(context, 220);
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          emphasized && moving ? -6 : 0,
          0,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: ocean.withValues(alpha: emphasized ? .15 : .055),
              blurRadius: emphasized ? 22 : 10,
              offset: Offset(0, emphasized ? 9 : 3),
            ),
          ],
        ),
        child: Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: emphasized ? const Color(0xffAAC5FF) : line,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onFocusChange: (focused) => setState(() => this.focused = focused),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRect(
                  child: AspectRatio(
                    aspectRatio: 1.62,
                    child: AnimatedScale(
                      scale: emphasized && moving ? 1.07 : 1,
                      duration: duration,
                      curve: Curves.easeOut,
                      child: LandmarkPhoto(
                        widget.place,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 13, 13, 15),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height:
                                  MediaQuery.textScalerOf(context).scale(15) *
                                  2.5,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  widget.place.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: ink,
                                    height: 1.25,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  color: ocean,
                                  size: 15,
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    widget.place.region,
                                    style: const TextStyle(
                                      color: muted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      AnimatedContainer(
                        duration: duration,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: emphasized ? ocean : const Color(0xffEDF3FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.arrow_outward_rounded,
                          size: 16,
                          color: emphasized ? Colors.white : ocean,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LandmarkGrid extends StatelessWidget {
  const LandmarkGrid({super.key, required this.cards});
  final List<LandmarkCard> cards;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      const gap = 16.0;
      final textScale = MediaQuery.textScalerOf(context).scale(1);
      final columns = ((size.maxWidth + gap) / (210 * textScale + gap))
          .floor()
          .clamp(1, cards.length);
      final width = (size.maxWidth - (columns - 1) * gap) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final (index, card) in cards.indexed)
            SizedBox(
              width: width,
              child: TravelReveal(order: index % columns, child: card),
            ),
        ],
      );
    },
  );
}

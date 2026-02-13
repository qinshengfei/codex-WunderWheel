import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const WunderWheelApp());
}

class WunderWheelApp extends StatelessWidget {
  const WunderWheelApp({super.key});

  @override
  Widget build(BuildContext context) {
    const base = Color(0xFFEFF3F8);
    return MaterialApp(
      title: 'WunderWheel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: base,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF18BED9),
          background: base,
        ),
        textTheme: Theme.of(context).textTheme.apply(
              bodyColor: const Color(0xFF1F2A44),
              displayColor: const Color(0xFF1F2A44),
            ),
      ),
      home: const AppRoot(),
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return _tab == 0
        ? LoginScreen(onContinue: () => setState(() => _tab = 1))
        : RideScreen(onBack: () => setState(() => _tab = 0));
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: onContinue,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(.55),
                  foregroundColor: const Color(0xFFB8C2D2),
                  shape: const StadiumBorder(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                ),
                child: const Text(
                  'SKIP FOR NOW',
                  style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1),
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Center(child: _BrandLogo()),
            const SizedBox(height: 14),
            const Center(
              child: Text(
                'WunderWheel',
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1D2D4D),
                ),
              ),
            ),
            const Center(
              child: Text(
                'FUN TECH FOR ALL',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 3,
                  color: Color(0xFF8EA2BA),
                ),
              ),
            ),
            const SizedBox(height: 48),
            const _FieldLabel('EMAIL ADDRESS'),
            const SizedBox(height: 8),
            const _InputCard(text: 'rider@wunderwheel.com'),
            const SizedBox(height: 22),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _FieldLabel('PASSWORD'),
                Text(
                  'FORGOT?',
                  style: TextStyle(
                    color: Color(0xFF10C5E6),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const _InputCard(text: '••••••••'),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0DB8D8),
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: const Color(0x550DB8D8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: const Text(
                'LOG IN',
                style: TextStyle(
                  fontSize: 34,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Spacer(),
            const Center(
              child: Text.rich(
                TextSpan(
                  text: 'Don’t have an account? ',
                  style: TextStyle(
                    color: Color(0xFF9AAAC0),
                    fontWeight: FontWeight.w600,
                  ),
                  children: [
                    TextSpan(
                      text: 'Sign Up',
                      style: TextStyle(
                        color: Color(0xFF11C5E6),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
            const Center(
              child: Text(
                'PROPULSION CONTROL V3.2',
                style: TextStyle(
                  color: Color(0xFFC6D1DF),
                  letterSpacing: 4,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RideScreen extends StatefulWidget {
  const RideScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<RideScreen> createState() => _RideScreenState();
}

class _RideScreenState extends State<RideScreen> {
  bool started = false;

  double get speed => started ? 7.1 : 0.0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TELEMETRY_LINK',
                        style: TextStyle(
                          color: Color(0xFFCCD5E2),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Electric Wheel - Bolt X l...',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: const Color(0xFF11C5E6).withOpacity(.14),
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFF9BE9F8)),
                            ),
                            child: const Icon(Icons.backpack_outlined,
                                color: Color(0xFF11C5E6)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 15,
                        color: Color(0x120A294D),
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Container(
                        width: 58,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFF08CC5D),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text('92%', style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _SpeedDial(speed: speed, active: started),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: _metricCard('PEAK', started ? '7.1' : '0.0')),
                        const SizedBox(width: 16),
                        Expanded(child: _metricCard('DISTANCE', '0.00')),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _roundMetric('TIMER', started ? '00:04' : '00:00',
                            color: const Color(0xFF10C5E6)),
                        _roundMetric('HEART', '72', color: const Color(0xFFF46969)),
                        _roundMetric('AVERAGE', started ? '2.6' : '0.0',
                            color: const Color(0xFF05CE59)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: ElevatedButton.icon(
                            onPressed: () => setState(() => started = !started),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: started
                                  ? const Color(0xFF1A2B49)
                                  : const Color(0xFF08B9D9),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                              padding: const EdgeInsets.symmetric(vertical: 20),
                            ),
                            icon: Icon(
                              started
                                  ? Icons.pause_circle_outline
                                  : Icons.play_circle_outline,
                            ),
                            label: Text(
                              started ? 'PAUSE' : 'START RIDE',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => setState(() => started = false),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFD9E1EE)),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                              padding: const EdgeInsets.symmetric(vertical: 20),
                            ),
                            child: const Text(
                              'RESET',
                              style: TextStyle(
                                color: Color(0xFF8D9DB6),
                                letterSpacing: 2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.78),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _Nav(icon: Icons.lightbulb_outline, label: 'LED'),
                  _Nav(icon: Icons.pedal_bike, label: 'RIDE', selected: true),
                  _Nav(icon: Icons.person_outline, label: 'PROFILE'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _metricCard(String title, String value) => Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.85),
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              blurRadius: 18,
              color: Color(0x150F1C3A),
              offset: Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFFB0BCCF),
                letterSpacing: 2,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      );

  Widget _roundMetric(String label, String value, {required Color color}) => Column(
        children: [
          Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD8E0ED), width: 4),
            ),
            alignment: Alignment.center,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 24,
                color: color == const Color(0xFFF46969)
                    ? const Color(0xFF2D3E58)
                    : const Color(0xFF22304B),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFBAC5D4),
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
}

class _SpeedDial extends StatelessWidget {
  const _SpeedDial({required this.speed, required this.active});

  final double speed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 460,
      height: 460,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: active
              ? [
                  const Color(0xFF57EC92).withOpacity(.50),
                  const Color(0xFFC8F8D9).withOpacity(.12),
                  Colors.transparent,
                ]
              : [
                  const Color(0xFF9FAFC6).withOpacity(.12),
                  const Color(0xFFCBD4E2).withOpacity(.12),
                  Colors.transparent,
                ],
        ),
      ),
      child: CustomPaint(
        painter: _DialNeedlePainter(active: active),
        child: Center(
          child: Container(
            width: 318,
            height: 318,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(.45),
              border: Border.all(color: Colors.white.withOpacity(.5), width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'VELOCITY',
                  style: TextStyle(
                    color: Color(0xFFBCC8DB),
                    letterSpacing: 4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  speed.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: 92,
                    color: active
                        ? const Color(0xFF0BCF59)
                        : const Color(0xFFA7B4C8),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Text(
                  'KM/H',
                  style: TextStyle(
                    color: Color(0xFFA0AEC3),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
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

class _DialNeedlePainter extends CustomPainter {
  const _DialNeedlePainter({required this.active});

  final bool active;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final paint = Paint()
      ..color = active ? const Color(0xFF20D86A) : const Color(0xFF9CADC6)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final angle = active ? math.pi : math.pi * .75;
    final end = Offset(
      center.dx + math.cos(angle) * size.width * .45,
      center.dy + math.sin(angle) * size.height * .45,
    );

    canvas.drawLine(center, end, paint);
    canvas.drawCircle(end, 11, Paint()..color = Colors.white);
    canvas.drawCircle(
      end,
      8,
      Paint()..color = active ? const Color(0xFF20D86A) : const Color(0xFFDCE3EF),
    );
  }

  @override
  bool shouldRepaint(covariant _DialNeedlePainter oldDelegate) {
    return oldDelegate.active != active;
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 128,
      height: 128,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            color: Color(0x190F2D4E),
            offset: Offset(0, 6),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: SizedBox(
        width: 66,
        height: 66,
        child: CustomPaint(
          painter: _LogoPainter(),
        ),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final pBlue = Paint()..color = const Color(0xFF0097ED);
    final pRed = Paint()..color = const Color(0xFFFF1F3D);
    final pStroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final left = Path()
      ..moveTo(size.width * .1, size.height * .08)
      ..lineTo(size.width * .47, size.height * .38)
      ..lineTo(size.width * .47, size.height * .92)
      ..lineTo(size.width * .3, size.height * .78)
      ..lineTo(size.width * .1, size.height * .92)
      ..close();

    final right = Path()
      ..moveTo(size.width * .53, size.height * .08)
      ..lineTo(size.width * .9, size.height * .38)
      ..lineTo(size.width * .9, size.height * .92)
      ..lineTo(size.width * .7, size.height * .78)
      ..lineTo(size.width * .53, size.height * .92)
      ..close();

    canvas.drawPath(left, pBlue);
    canvas.drawPath(right, pRed);
    canvas.drawPath(left, pStroke);
    canvas.drawPath(right, pStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFFA1B2C9),
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
      ),
    );
  }
}

class _InputCard extends StatelessWidget {
  const _InputCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.83),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            color: Color(0x180F233E),
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFB3C1D4),
          fontSize: 30,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Nav extends StatelessWidget {
  const _Nav({required this.icon, required this.label, this.selected = false});

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF09BEDC) : const Color(0xFFC4CEDD);
    return Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

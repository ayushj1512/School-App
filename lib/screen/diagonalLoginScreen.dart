import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: DiagonalAnimatedAuth(), debugShowCheckedModeBanner: false));

enum SelectedSide { none, login, signup }

class DiagonalAnimatedAuth extends StatefulWidget {
  const DiagonalAnimatedAuth({super.key});

  @override
  State<DiagonalAnimatedAuth> createState() => _DiagonalAnimatedAuthState();
}

class _DiagonalAnimatedAuthState extends State<DiagonalAnimatedAuth>
    with TickerProviderStateMixin {
  SelectedSide selected = SelectedSide.none;
  late AnimationController _controller;
  late Animation<double> _animation;

  bool showForm = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  void selectSide(SelectedSide side) {
    setState(() => selected = side);
    _controller.forward().then((_) => setState(() => showForm = true));
  }

  void reset() {
    setState(() => showForm = false);
    _controller.reverse().then((_) => setState(() => selected = SelectedSide.none));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          if (selected == SelectedSide.none) ...[
            GestureDetector(
              onTap: () => selectSide(SelectedSide.login),
              child: ClipPath(
                clipper: LeftDiagonalClipper(),
                child: Container(
                  width: size.width,
                  height: size.height,
                  color: Colors.deepPurple,
                  child: const Center(
                    child: Text("Login",
                        style: TextStyle(color: Colors.white, fontSize: 28)),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => selectSide(SelectedSide.signup),
              child: ClipPath(
                clipper: RightDiagonalClipper(),
                child: Container(
                  width: size.width,
                  height: size.height,
                  color: Colors.pink,
                  child: const Center(
                    child: Text("Sign Up",
                        style: TextStyle(color: Colors.white, fontSize: 28)),
                  ),
                ),
              ),
            ),
          ],
          if (selected != SelectedSide.none)
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return CustomPaint(
                  size: size,
                  painter: ExpandingDiagonalPainter(
                    progress: _animation.value,
                    color: selected == SelectedSide.login
                        ? Colors.deepPurple
                        : Colors.pink,
                    isLogin: selected == SelectedSide.login,
                  ),
                  child: _animation.value == 1
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(selected == SelectedSide.login ? "Login" : "Sign Up",
                                    style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white)),
                                const SizedBox(height: 20),
                                TextField(
                                  decoration: InputDecoration(
                                    hintText: "Email",
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    hintText: "Password",
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: selected == SelectedSide.login
                                        ? Colors.deepPurple
                                        : Colors.pink,
                                  ),
                                  child: Text(selected == SelectedSide.login ? "Login" : "Sign Up"),
                                ),
                                const SizedBox(height: 16),
                                TextButton(
                                  onPressed: reset,
                                  child: const Text("Back",
                                      style: TextStyle(color: Colors.white)),
                                )
                              ],
                            ),
                          ),
                        )
                      : null,
                );
              },
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class LeftDiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(0, size.height)
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class RightDiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ExpandingDiagonalPainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isLogin;

  ExpandingDiagonalPainter({
    required this.progress,
    required this.color,
    required this.isLogin,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    if (isLogin) {
      path
        ..lineTo(0, size.height)
        ..lineTo(size.width * progress, size.height * (1 - progress))
        ..lineTo(size.width * progress, 0)
        ..close();
    } else {
      path
        ..moveTo(size.width, 0)
        ..lineTo(size.width, size.height)
        ..lineTo(size.width * (1 - progress), size.height * progress)
        ..lineTo(size.width * (1 - progress), 0)
        ..close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ExpandingDiagonalPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

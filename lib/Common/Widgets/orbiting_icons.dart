// import 'dart:math' as math;
// import 'package:flutter/material.dart';

// /// A widget that displays circles orbiting around a center point.
// /// Each circle moves in its own orbit with customizable properties.
// class OrbitingCircles extends StatelessWidget {
//   // Constructor with named parameters for better readability
//   const OrbitingCircles({
//     super.key,
//     this.children, // Widgets to display inside the orbiting circles
//     this.orbitDuration = 20, // Time for one complete orbit (in seconds)
//     this.startDelay = 10, // Delay before animation starts (in seconds)
//     this.orbitRadius = 50, // Base radius for the first orbit
//     this.showOrbitPaths = true, this.centerWidget, // Whether to show the circular paths
//   });

//   // Properties with clear names and documentation
//   final List<Widget>? children; // Optional list of child widgets
//   final Widget? centerWidget;
//   final double orbitDuration; // How long one orbit takes
//   final double startDelay; // Delay before starting animation
//   final double orbitRadius; // Base radius of the first orbit
//   final bool showOrbitPaths; // Show or hide orbit paths

//   @override
//   Widget build(BuildContext context) {
//     // Check if we're in dark mode
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;

//     // Calculate the size needed to contain all orbits
//     // We use 3 times the base radius to accommodate all orbits
//     final containerSize = orbitRadius * 3;

//     return SizedBox(
//       width: containerSize * 2.5,
//       height: containerSize * 2.5,
//       child: Stack(
//         fit: StackFit.expand,
//         children: [
//           // Draw orbit paths if enabled
//           if (showOrbitPaths) ..._buildOrbitPaths(isDarkMode),
         
//           // Draw orbiting circles if there are children
//           if (children != null) ..._buildOrbitingCircles(isDarkMode),
//         if (centerWidget != null) Center(child: centerWidget!),
//         ],
//       ),
//     );
//   }

//   // Helper method to build orbit path circles
//   List<Widget> _buildOrbitPaths(bool isDarkMode) {
//     return List.generate(3, (index) {
//       final pathRadius = orbitRadius * (index + 1);
//       return Center(
//         child: Container(
//           width: pathRadius * 2,
//           height: pathRadius * 2,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(
//               color: _getPathColor(isDarkMode),
//               width: 1,
//             ),
//           ),
//         ),
//       );
//     });
//   }

//   // Helper method to build the orbiting circles
//   List<Widget> _buildOrbitingCircles(bool isDarkMode) {
//     return List.generate(
//       children!.length,
//       (index) {
//         final circleRadius = orbitRadius * (index + 1);
//         return Center(
//           child: SingleOrbitingCircle(
//             duration: orbitDuration,
//             delay: startDelay * index,
//             radius: circleRadius,
//             moveClockwise: index.isEven,
//             isDarkMode: isDarkMode,
//             child: children![index],
//           ),
//         );
//       },
//     );
//   }

//   // Helper method to get the color for paths
//   Color _getPathColor(bool isDarkMode) {
//     return isDarkMode
//         ? Colors.white.withOpacity(0.1)
//         : Colors.black.withOpacity(0.1);
//   }
// }

// /// A single orbiting circle widget that handles its own animation
// class SingleOrbitingCircle extends StatefulWidget {
//   const SingleOrbitingCircle({
//     super.key,
//     required this.duration,
//     required this.delay,
//     required this.radius,
//     required this.isDarkMode,
//     required this.moveClockwise,
//     this.child,
//   });

//   final double duration; // Time for one complete orbit
//   final double delay; // Delay before animation starts
//   final double radius; // Distance from center
//   final bool isDarkMode; // Current theme mode
//   final bool moveClockwise; // Direction of movement
//   final Widget? child; // Widget to display inside circle

//   @override
//   State<SingleOrbitingCircle> createState() => _SingleOrbitingCircleState();
// }

// class _SingleOrbitingCircleState extends State<SingleOrbitingCircle>
//     with SingleTickerProviderStateMixin {
//   // Animation controller for circular movement
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();

//     // Setup the animation controller
//     _controller = AnimationController(
//       duration: Duration(seconds: widget.duration.toInt()),
//       vsync: this,
//     );

//     // Start animation after delay
//     Future.delayed(Duration(seconds: widget.delay.toInt()), () {
//       if (mounted) {
//         _controller.repeat(); // Continuously repeat the animation
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Clean up the controller
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _controller,
//       builder: (context, child) {
//         // Calculate the current position in the orbit
//         final angle = widget.moveClockwise
//             ? -_controller.value * 2 * math.pi // Clockwise
//             : _controller.value * 2 * math.pi; // Counter-clockwise

//         // Use transform to position the circle
//         return Transform(
//           transform: Matrix4.identity()
//             ..translate(
//               widget.radius * math.cos(angle), // X position
//               widget.radius * math.sin(angle), // Y position
//             ),
//           child: _buildCircle(),
//         );
//       },
//     );
//   }

//   // Helper method to build the circle
//   Widget _buildCircle() {
//     final circleColor = widget.isDarkMode
//         ? Colors.white.withOpacity(0.1)
//         : Colors.black.withOpacity(0.1);

//     return Container(
//       width: 40,
//       height: 40,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: circleColor,
//         border: Border.all(color: circleColor),
//       ),
//       child: Center(child: widget.child),
//     );
//   }
// }

import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A widget that displays circles orbiting around a center point.
/// Each circle moves in its own orbit with customizable properties.
class OrbitingCircles extends StatelessWidget {
  // Constructor with named parameters for better readability
  const OrbitingCircles({
    super.key,
    required this.orbitWidgets, // Changed to List<List<Widget>>
    this.orbitDurationMin = 15, // Minimum time for one complete orbit (in seconds)
    this.orbitDurationMax = 30, // Maximum time for one complete orbit (in seconds)
    this.orbitRadius = 50, // Base radius for the first orbit
    this.showOrbitPaths = true,
    this.centerWidget,
  });

  // Properties with clear names and documentation
  final List<List<Widget>> orbitWidgets; // List of lists, where each inner list is an orbit
  final Widget? centerWidget;
  final double orbitDurationMin; // Minimum duration for an orbit
  final double orbitDurationMax; // Maximum duration for an orbit
  final double orbitRadius; // Base radius of the first orbit
  final bool showOrbitPaths; // Show or hide orbit paths

  @override
  Widget build(BuildContext context) {
    // Check if we're in dark mode
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Calculate the size needed to contain all orbits
    // We use (number of orbits + 1) times the base radius to accommodate all orbits
    // The +1 ensures there's enough space if orbitRadius is small and there are many orbits
    final containerSize = orbitRadius * (orbitWidgets.length + 1);

    return SizedBox(
      width: containerSize * 2.5,
      height: containerSize * 2.5,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Draw orbit paths if enabled (draws based on the number of specified orbits)
          if (showOrbitPaths) ..._buildOrbitPaths(isDarkMode),

          // Draw orbiting circles
          ..._buildOrbitingCircles(isDarkMode),

          // Draw center widget on top
          if (centerWidget != null) Center(child: centerWidget!), // Ensure center widget is on top
        ],
      ),
    );
  }

  // Helper method to build orbit path circles
  List<Widget> _buildOrbitPaths(bool isDarkMode) {
    return List.generate(orbitWidgets.length, (index) {
      final pathRadius = orbitRadius * (index + 1);
      return Center(
        child: Container(
          width: pathRadius * 2,
          height: pathRadius * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: _getPathColor(isDarkMode),
              width: 1,
            ),
          ),
        ),
      );
    });
  }

  // Helper method to build the orbiting circles
// In OrbitingCircles class
List<Widget> _buildOrbitingCircles(bool isDarkMode) {
  final List<Widget> orbitingCircles = [];
  final  random = math.Random();

  for (int orbitIndex = 0; orbitIndex < orbitWidgets.length; orbitIndex++) {
    final currentOrbitChildren = orbitWidgets[orbitIndex];
    final circleRadius = orbitRadius * (orbitIndex + 1);

    // Generate a random duration for this entire orbit
    final orbitDuration = orbitDurationMin +
        random.nextDouble() * (orbitDurationMax - orbitDurationMin);

    // Generate a random delay for the start of this orbit
    // final orbitStartDelay = random.nextDouble() * orbitDurationMax;
final orbitStartDelay = random.nextDouble() * 1.5; // Or 2.0. This limits max delay to 1.5 seconds.
    // Determine rotation direction for this orbit
    final moveClockwise = random.nextBool();

    // Calculate the base angle increment for even distribution
    final double angleIncrement = (2 * math.pi) / currentOrbitChildren.length;

    for (int childIndex = 0; childIndex < currentOrbitChildren.length; childIndex++) {
      // Calculate a base even angle
      final double baseAngle = angleIncrement * childIndex;

      // Add a small random jitter to the angle to make it less perfectly aligned
      // The jitter range should be smaller than half of angleIncrement to prevent major overlaps
      final double jitterRange = angleIncrement * 0.2; // Adjust this value (e.g., 0.1 to 0.4)
      final double randomJitter = (random.nextDouble() * 2 - 1) * jitterRange; // Random between -jitterRange and +jitterRange

      final double startAngleOffset = baseAngle + randomJitter;

      orbitingCircles.add(
        Center(
          child: SingleOrbitingCircle(
            duration: orbitDuration,
            delay: orbitStartDelay,
            radius: circleRadius,
            isDarkMode: isDarkMode,
            moveClockwise: moveClockwise,
            startAngleOffset: startAngleOffset,
            child: currentOrbitChildren[childIndex],
          ),
        ),
      );
    }
  }
  return orbitingCircles;
}
  // Helper method to get the color for paths
  Color _getPathColor(bool isDarkMode) {
    return isDarkMode
        ? Colors.white.withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.1);
  }
}

/// A single orbiting circle widget that handles its own animation
class SingleOrbitingCircle extends StatefulWidget {
  const SingleOrbitingCircle({
    super.key,
    required this.duration, // Duration for a full orbit
    required this.delay, // Delay before animation starts
    required this.radius, // Distance from center
    required this.isDarkMode, // Current theme mode
    required this.moveClockwise, // Direction of movement
    required this.startAngleOffset, // Initial angle offset for this specific widget
    this.child, // Widget to display inside circle
  });

  final double duration;
  final double delay;
  final double radius;
  final bool isDarkMode;
  final bool moveClockwise;
  final double startAngleOffset; // New property for initial angle
  final Widget? child;

  @override
  State<SingleOrbitingCircle> createState() => _SingleOrbitingCircleState();
}

class _SingleOrbitingCircleState extends State<SingleOrbitingCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(milliseconds: (widget.duration * 1000).toInt()), // Use milliseconds for precision
      vsync: this,
    );

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) {
        _controller.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Calculate the current position in the orbit
        // Add the startAngleOffset to the calculated angle
        final angle = (widget.moveClockwise
                ? -_controller.value * 2 * math.pi
                : _controller.value * 2 * math.pi) +
            widget.startAngleOffset; // Apply the initial offset

        return Transform(
          transform: Matrix4.translationValues(
            widget.radius * math.cos(angle), // X position
            widget.radius * math.sin(angle), // Y position
            0.0,
          ),
          child: _buildCircle(),
        );
      },
    );
  }

  Widget _buildCircle() {
    final circleColor = widget.isDarkMode
        ? Colors.white.withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.1);

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: circleColor,
        border: Border.all(color: circleColor),
      ),
      child: Center(child: widget.child),
    );
  }
}
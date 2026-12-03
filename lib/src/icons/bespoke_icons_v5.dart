import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/aura_fx.dart';
import '../core/sound/sound.dart';
import '../core/spring.dart';
import '../core/springs.dart';
import '../core/theme.dart';
import 'icon_shell.dart';

/// Metadata for all 43 multi-part bespoke live icons added in v5 (100 -> 143 bespoke icons).
const List<({String slug, String title, KIconTier tier})> kipluoBespokeV5Icons = [
  (slug: 'saved-check-icon', title: 'Saved Check Icon', tier: KIconTier.free),
  (slug: 'message-dots-icon', title: 'Message Dots Icon', tier: KIconTier.free),
  (slug: 'windmill-spin-icon', title: 'Windmill Spin Icon', tier: KIconTier.free),
  (slug: 'lightbulb-glow-icon', title: 'Lightbulb Glow Icon', tier: KIconTier.free),
  (slug: 'globe-spin-icon', title: 'Globe Spin Icon', tier: KIconTier.free),
  (slug: 'toggle-switch-icon', title: 'Toggle Switch Icon', tier: KIconTier.free),
  (slug: 'feather-quill-icon', title: 'Feather Quill Icon', tier: KIconTier.free),
  (slug: 'handshake-deal-icon', title: 'Handshake Deal Icon', tier: KIconTier.free),
  (slug: 'broom-sweep-icon', title: 'Broom Sweep Icon', tier: KIconTier.free),
  (slug: 'pushpin-tack-icon', title: 'Pushpin Tack Icon', tier: KIconTier.free),
  (slug: 'calculator-tap-icon', title: 'Calculator Tap Icon', tier: KIconTier.free),
  (slug: 'building-tower-icon', title: 'Building Tower Icon', tier: KIconTier.free),
  (slug: 'glasses-glint-icon', title: 'Glasses Glint Icon', tier: KIconTier.free),
  (slug: 'headset-mic-icon', title: 'Headset Mic Icon', tier: KIconTier.free),
  (slug: 'door-swing-icon', title: 'Door Swing Icon', tier: KIconTier.free),
  (slug: 'dog-bone-icon', title: 'Dog Bone Icon', tier: KIconTier.free),
  (slug: 'folded-map-icon', title: 'Folded Map Icon', tier: KIconTier.free),
  (slug: 'ice-cream-scoop-icon', title: 'Ice Cream Scoop Icon', tier: KIconTier.free),
  (slug: 'lasso-loop-icon', title: 'Lasso Loop Icon', tier: KIconTier.free),
  (slug: 'beach-umbrella-icon', title: 'Beach Umbrella Icon', tier: KIconTier.free),
  (slug: 'dumbbell-lift-icon', title: 'Dumbbell Lift Icon', tier: KIconTier.free),
  (slug: 'parachute-float-icon', title: 'Parachute Float Icon', tier: KIconTier.free),
  (slug: 'robot-bot-icon', title: 'Robot Bot Icon', tier: KIconTier.free),
  (slug: 'briefcase-snap-icon', title: 'Briefcase Snap Icon', tier: KIconTier.free),
  (slug: 'earth-planet-icon', title: 'Earth Planet Icon', tier: KIconTier.free),
  (slug: 'flashlight-beam-icon', title: 'Flashlight Beam Icon', tier: KIconTier.free),
  (slug: 'isometric-cube-icon', title: 'Isometric Cube Icon', tier: KIconTier.free),
  (slug: 'book-flip-icon', title: 'Book Flip Icon', tier: KIconTier.free),
  (slug: 'laptop-open-icon', title: 'Laptop Open Icon', tier: KIconTier.free),
  (slug: 'scooter-ride-icon', title: 'Scooter Ride Icon', tier: KIconTier.free),
  (slug: 'smartphone-buzz-icon', title: 'Smartphone Buzz Icon', tier: KIconTier.free),
  (slug: 'water-drop-icon', title: 'Water Drop Icon', tier: KIconTier.free),
  (slug: 'sailboat-rock-icon', title: 'Sailboat Rock Icon', tier: KIconTier.free),
  (slug: 'eraser-rub-icon', title: 'Eraser Rub Icon', tier: KIconTier.free),
  (slug: 'fan-spin-icon', title: 'Fan Spin Icon', tier: KIconTier.free),
  (slug: 'fork-knife-icon', title: 'Fork Knife Icon', tier: KIconTier.free),
  (slug: 'emoji-smile-icon', title: 'Emoji Smile Icon', tier: KIconTier.free),
  (slug: 'banknote-money-icon', title: 'Banknote Money Icon', tier: KIconTier.free),
  (slug: 'bed-bounce-icon', title: 'Bed Bounce Icon', tier: KIconTier.free),
  (slug: 'puzzle-snap-icon', title: 'Puzzle Snap Icon', tier: KIconTier.free),
  (slug: 'fuel-can-icon', title: 'Fuel Can Icon', tier: KIconTier.free),
  (slug: 'diamond-sparkle-icon', title: 'Diamond Sparkle Icon', tier: KIconTier.free),
  (slug: 'emoji-laugh-icon', title: 'Emoji Laugh Icon', tier: KIconTier.free),
];

enum _B5Fill { none, surface, accent, ok, bad, line }

sealed class _B5Shape {
  const _B5Shape();
}

class _B5Rect extends _B5Shape {
  const _B5Rect(this.x, this.y, this.w, this.h, this.rx, this.fill);
  final double x, y, w, h, rx;
  final _B5Fill fill;
}

class _B5Circle extends _B5Shape {
  const _B5Circle(this.cx, this.cy, this.r, this.fill);
  final double cx, cy, r;
  final _B5Fill fill;
}

class _B5Line extends _B5Shape {
  const _B5Line(this.x1, this.y1, this.x2, this.y2);
  final double x1, y1, x2, y2;
}

class _B5Poly extends _B5Shape {
  const _B5Poly(this.pts, this.closed, this.fill);
  final List<Offset> pts;
  final bool closed;
  final _B5Fill fill;
}

class _B5Arc extends _B5Shape {
  const _B5Arc(this.cx, this.cy, this.r, this.startDeg, this.endDeg);
  final double cx, cy, r, startDeg, endDeg;
}

class _BespokeV5Spec {
  const _BespokeV5Spec({
    required this.slug,
    required this.title,
    required this.tier,
    required this.motion,
    required this.fx,
    required this.hSfx,
    required this.cSfx,
    required this.px,
    required this.py,
    required this.base,
    required this.mover,
  });

  final String slug, title, motion, fx;
  final KIconTier tier;
  final KSound hSfx, cSfx;
  final double px, py;
  final List<_B5Shape> base, mover;
}

const Map<String, _BespokeV5Spec> _v5Specs = {
  'saved-check-icon': _BespokeV5Spec(
    slug: 'saved-check-icon',
    title: 'Saved Check Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'sparkles',
    hSfx: KSound.tick,
    cSfx: KSound.chime,
    px: 24,
    py: 24,
    base: [_B5Rect(9, 9, 30, 30, 8, _B5Fill.surface)],
    mover: [_B5Rect(13, 13, 22, 22, 5, _B5Fill.ok), _B5Poly([Offset(17, 24.5), Offset(22, 29.5), Offset(31.5, 19)], false, _B5Fill.none)],
  ),
  'message-dots-icon': _BespokeV5Spec(
    slug: 'message-dots-icon',
    title: 'Message Dots Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'rays',
    hSfx: KSound.blip,
    cSfx: KSound.pop,
    px: 24,
    py: 22,
    base: [_B5Poly([Offset(10, 12), Offset(38, 12), Offset(40, 14), Offset(40, 30), Offset(38, 32), Offset(20, 32), Offset(13, 38), Offset(13, 32), Offset(10, 32), Offset(8, 30), Offset(8, 14)], true, _B5Fill.surface)],
    mover: [_B5Circle(17.5, 22, 2.2, _B5Fill.accent), _B5Circle(24, 22, 2.2, _B5Fill.accent), _B5Circle(30.5, 22, 2.2, _B5Fill.accent)],
  ),
  'windmill-spin-icon': _BespokeV5Spec(
    slug: 'windmill-spin-icon',
    title: 'Windmill Spin Icon',
    tier: KIconTier.free,
    motion: 'spin',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.swish,
    px: 24,
    py: 19,
    base: [_B5Poly([Offset(19, 21), Offset(29, 21), Offset(32, 40), Offset(16, 40)], true, _B5Fill.surface), _B5Rect(21.5, 32, 5, 8, 2.5, _B5Fill.accent), _B5Line(13, 40, 35, 40)],
    mover: [_B5Poly([Offset(24, 19), Offset(14, 9), Offset(17, 7), Offset(24, 16)], true, _B5Fill.accent), _B5Poly([Offset(24, 19), Offset(34, 9), Offset(36, 12), Offset(27, 19)], true, _B5Fill.accent), _B5Poly([Offset(24, 19), Offset(34, 29), Offset(31, 31), Offset(24, 22)], true, _B5Fill.accent), _B5Poly([Offset(24, 19), Offset(14, 29), Offset(12, 26), Offset(21, 19)], true, _B5Fill.accent), _B5Circle(24, 19, 2.5, _B5Fill.surface)],
  ),
  'lightbulb-glow-icon': _BespokeV5Spec(
    slug: 'lightbulb-glow-icon',
    title: 'Lightbulb Glow Icon',
    tier: KIconTier.free,
    motion: 'burst',
    fx: 'rays',
    hSfx: KSound.click,
    cSfx: KSound.sparkle,
    px: 24,
    py: 20,
    base: [_B5Rect(19, 32, 10, 5, 2, _B5Fill.surface), _B5Line(20, 40, 28, 40), _B5Line(21, 35, 27, 35)],
    mover: [_B5Circle(24, 20, 11, _B5Fill.accent), _B5Poly([Offset(20, 28), Offset(21.5, 32), Offset(26.5, 32), Offset(28, 28)], true, _B5Fill.accent), _B5Poly([Offset(21, 21), Offset(23, 18), Offset(25, 21), Offset(27, 18)], false, _B5Fill.none), _B5Line(24, 21, 24, 28)],
  ),
  'globe-spin-icon': _BespokeV5Spec(
    slug: 'globe-spin-icon',
    title: 'Globe Spin Icon',
    tier: KIconTier.free,
    motion: 'spin',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.space,
    px: 24,
    py: 24,
    base: [_B5Circle(24, 24, 15, _B5Fill.surface)],
    mover: [_B5Circle(24, 24, 15, _B5Fill.none), _B5Line(9, 24, 39, 24), _B5Line(24, 9, 24, 39), _B5Arc(16, 24, 12, -55, 55), _B5Arc(32, 24, 12, 125, 235), _B5Circle(24, 24, 3, _B5Fill.accent)],
  ),
  'toggle-switch-icon': _BespokeV5Spec(
    slug: 'toggle-switch-icon',
    title: 'Toggle Switch Icon',
    tier: KIconTier.free,
    motion: 'slideX',
    fx: 'rays',
    hSfx: KSound.tick,
    cSfx: KSound.boop,
    px: 17,
    py: 24,
    base: [_B5Rect(6, 15, 36, 18, 9, _B5Fill.surface)],
    mover: [_B5Circle(16.5, 24, 6, _B5Fill.accent), _B5Circle(16.5, 24, 2, _B5Fill.surface)],
  ),
  'feather-quill-icon': _BespokeV5Spec(
    slug: 'feather-quill-icon',
    title: 'Feather Quill Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'sparkles',
    hSfx: KSound.swish,
    cSfx: KSound.sparkle,
    px: 13,
    py: 36,
    base: [_B5Line(9, 39, 17, 39)],
    mover: [_B5Poly([Offset(12, 36), Offset(16, 22), Offset(24, 13), Offset(35, 9), Offset(37, 13), Offset(32, 23), Offset(22, 31), Offset(15, 34)], true, _B5Fill.accent), _B5Line(12, 36, 33, 13), _B5Line(26, 20, 31, 20), _B5Line(20, 26, 26, 26)],
  ),
  'handshake-deal-icon': _BespokeV5Spec(
    slug: 'handshake-deal-icon',
    title: 'Handshake Deal Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'rays',
    hSfx: KSound.boop,
    cSfx: KSound.clack,
    px: 24,
    py: 24,
    base: [_B5Poly([Offset(6, 18), Offset(13, 16), Offset(17, 25), Offset(10, 28)], true, _B5Fill.surface), _B5Poly([Offset(42, 18), Offset(35, 16), Offset(31, 25), Offset(38, 28)], true, _B5Fill.surface)],
    mover: [_B5Poly([Offset(14, 22), Offset(22, 16), Offset(33, 21), Offset(30, 31), Offset(20, 33), Offset(14, 28)], true, _B5Fill.accent), _B5Line(20, 25, 25, 29), _B5Line(24, 23, 29, 27), _B5Line(27, 20, 32, 24)],
  ),
  'broom-sweep-icon': _BespokeV5Spec(
    slug: 'broom-sweep-icon',
    title: 'Broom Sweep Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'sparkles',
    hSfx: KSound.swipe,
    cSfx: KSound.swish,
    px: 33,
    py: 13,
    base: [_B5Line(36, 10, 24, 23), _B5Circle(36, 10, 2, _B5Fill.surface)],
    mover: [_B5Poly([Offset(20, 20), Offset(27, 27), Offset(17, 39), Offset(8, 30)], true, _B5Fill.accent), _B5Line(19, 23, 25, 29), _B5Line(14, 34, 18, 29), _B5Line(11, 31, 15, 26)],
  ),
  'pushpin-tack-icon': _BespokeV5Spec(
    slug: 'pushpin-tack-icon',
    title: 'Pushpin Tack Icon',
    tier: KIconTier.free,
    motion: 'drop',
    fx: 'ring',
    hSfx: KSound.tick,
    cSfx: KSound.clack,
    px: 24,
    py: 28,
    base: [_B5Line(18, 30, 11, 37), _B5Circle(11, 37, 1.4, _B5Fill.line)],
    mover: [_B5Poly([Offset(24, 10), Offset(38, 24), Offset(34, 27), Offset(29, 25), Offset(22, 32), Offset(16, 26), Offset(23, 19), Offset(21, 14)], true, _B5Fill.accent), _B5Line(25, 17, 31, 23)],
  ),
  'calculator-tap-icon': _BespokeV5Spec(
    slug: 'calculator-tap-icon',
    title: 'Calculator Tap Icon',
    tier: KIconTier.free,
    motion: 'blink',
    fx: 'rays',
    hSfx: KSound.tick,
    cSfx: KSound.click,
    px: 24,
    py: 16,
    base: [_B5Rect(11, 8, 26, 32, 5, _B5Fill.surface), _B5Circle(17, 25, 1.8, _B5Fill.line), _B5Circle(24, 25, 1.8, _B5Fill.line), _B5Circle(31, 25, 1.8, _B5Fill.line), _B5Circle(17, 32, 1.8, _B5Fill.line), _B5Circle(24, 32, 1.8, _B5Fill.line), _B5Rect(29, 30, 4, 4, 1, _B5Fill.ok)],
    mover: [_B5Rect(15, 12, 18, 7, 2, _B5Fill.accent), _B5Line(27, 15.5, 30, 15.5)],
  ),
  'building-tower-icon': _BespokeV5Spec(
    slug: 'building-tower-icon',
    title: 'Building Tower Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'rays',
    hSfx: KSound.blip,
    cSfx: KSound.pop,
    px: 24,
    py: 24,
    base: [_B5Rect(12, 9, 24, 31, 3, _B5Fill.surface), _B5Line(8, 40, 40, 40), _B5Rect(21, 32, 6, 8, 1.5, _B5Fill.line)],
    mover: [_B5Rect(16, 13, 4.5, 4, 1, _B5Fill.accent), _B5Rect(27.5, 13, 4.5, 4, 1, _B5Fill.accent), _B5Rect(16, 20, 4.5, 4, 1, _B5Fill.accent), _B5Rect(27.5, 20, 4.5, 4, 1, _B5Fill.accent), _B5Rect(16, 26.5, 4.5, 3.5, 1, _B5Fill.accent), _B5Rect(27.5, 26.5, 4.5, 3.5, 1, _B5Fill.accent)],
  ),
  'glasses-glint-icon': _BespokeV5Spec(
    slug: 'glasses-glint-icon',
    title: 'Glasses Glint Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'sparkles',
    hSfx: KSound.tick,
    cSfx: KSound.sparkle,
    px: 24,
    py: 25,
    base: [_B5Line(7, 24, 10, 17), _B5Line(41, 24, 38, 17), _B5Arc(24, 26, 3.5, -160, -20)],
    mover: [_B5Circle(14.5, 26, 6.5, _B5Fill.surface), _B5Circle(33.5, 26, 6.5, _B5Fill.surface), _B5Line(12, 23, 15.5, 26.5), _B5Line(31, 23, 34.5, 26.5), _B5Circle(14.5, 26, 2.2, _B5Fill.accent), _B5Circle(33.5, 26, 2.2, _B5Fill.accent)],
  ),
  'headset-mic-icon': _BespokeV5Spec(
    slug: 'headset-mic-icon',
    title: 'Headset Mic Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'ring',
    hSfx: KSound.blip,
    cSfx: KSound.pop,
    px: 36,
    py: 27,
    base: [_B5Arc(24, 24, 14, -180, 0), _B5Rect(8, 22, 6, 11, 3, _B5Fill.surface), _B5Rect(34, 22, 6, 11, 3, _B5Fill.surface)],
    mover: [_B5Poly([Offset(37, 32), Offset(35, 37), Offset(26, 38)], false, _B5Fill.none), _B5Rect(21, 35.5, 6, 4.5, 2.2, _B5Fill.accent)],
  ),
  'door-swing-icon': _BespokeV5Spec(
    slug: 'door-swing-icon',
    title: 'Door Swing Icon',
    tier: KIconTier.free,
    motion: 'slideX',
    fx: 'rays',
    hSfx: KSound.clack,
    cSfx: KSound.flip,
    px: 16,
    py: 24,
    base: [_B5Rect(13, 8, 22, 32, 3, _B5Fill.surface), _B5Line(9, 40, 39, 40)],
    mover: [_B5Rect(16, 11, 16, 29, 2, _B5Fill.accent), _B5Circle(28.5, 25.5, 1.8, _B5Fill.surface)],
  ),
  'dog-bone-icon': _BespokeV5Spec(
    slug: 'dog-bone-icon',
    title: 'Dog Bone Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'sparkles',
    hSfx: KSound.boop,
    cSfx: KSound.jump,
    px: 24,
    py: 24,
    base: [_B5Line(14, 38, 34, 38)],
    mover: [_B5Poly([Offset(16, 28), Offset(28, 16), Offset(32, 20), Offset(20, 32)], true, _B5Fill.accent), _B5Circle(13.5, 29.5, 4.2, _B5Fill.surface), _B5Circle(18.5, 34.5, 4.2, _B5Fill.surface), _B5Circle(29.5, 13.5, 4.2, _B5Fill.surface), _B5Circle(34.5, 18.5, 4.2, _B5Fill.surface)],
  ),
  'folded-map-icon': _BespokeV5Spec(
    slug: 'folded-map-icon',
    title: 'Folded Map Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'ring',
    hSfx: KSound.flip,
    cSfx: KSound.pop,
    px: 24,
    py: 24,
    base: [_B5Poly([Offset(8, 14), Offset(18, 11), Offset(18, 36), Offset(8, 39)], true, _B5Fill.surface), _B5Poly([Offset(18, 11), Offset(30, 15), Offset(30, 40), Offset(18, 36)], true, _B5Fill.surface), _B5Poly([Offset(30, 15), Offset(40, 12), Offset(40, 37), Offset(30, 40)], true, _B5Fill.surface)],
    mover: [_B5Poly([Offset(13, 28), Offset(22, 23), Offset(27, 29), Offset(35, 22)], false, _B5Fill.none), _B5Circle(24, 19, 4.2, _B5Fill.accent), _B5Circle(24, 19, 1.5, _B5Fill.surface)],
  ),
  'ice-cream-scoop-icon': _BespokeV5Spec(
    slug: 'ice-cream-scoop-icon',
    title: 'Ice Cream Scoop Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'sparkles',
    hSfx: KSound.squish,
    cSfx: KSound.pop,
    px: 24,
    py: 17,
    base: [_B5Poly([Offset(17, 24), Offset(31, 24), Offset(24, 41)], true, _B5Fill.surface), _B5Line(20, 29, 28, 29), _B5Line(22, 34, 26, 34)],
    mover: [_B5Circle(24, 17.5, 8.5, _B5Fill.accent), _B5Circle(17.5, 22, 3.2, _B5Fill.accent), _B5Circle(30.5, 22, 3.2, _B5Fill.accent), _B5Circle(24, 9.5, 2.2, _B5Fill.bad)],
  ),
  'lasso-loop-icon': _BespokeV5Spec(
    slug: 'lasso-loop-icon',
    title: 'Lasso Loop Icon',
    tier: KIconTier.free,
    motion: 'spin',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.swish,
    px: 24,
    py: 21,
    base: [_B5Poly([Offset(15, 29), Offset(14, 35), Offset(18, 39), Offset(25, 38)], false, _B5Fill.none), _B5Circle(15, 28, 2.6, _B5Fill.surface)],
    mover: [_B5Rect(9, 11, 30, 17, 8.5, _B5Fill.none), _B5Circle(24, 19.5, 3.5, _B5Fill.accent), _B5Circle(34, 14, 2, _B5Fill.accent)],
  ),
  'beach-umbrella-icon': _BespokeV5Spec(
    slug: 'beach-umbrella-icon',
    title: 'Beach Umbrella Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'rays',
    hSfx: KSound.whoosh,
    cSfx: KSound.splash,
    px: 24,
    py: 24,
    base: [_B5Poly([Offset(9, 39), Offset(18, 35), Offset(30, 35), Offset(39, 39)], true, _B5Fill.surface), _B5Line(24, 21, 21, 36)],
    mover: [_B5Poly([Offset(9, 22), Offset(15, 12), Offset(25, 10), Offset(35, 14), Offset(39, 24)], true, _B5Fill.accent), _B5Line(25, 10, 21, 22), _B5Line(25, 10, 30, 23), _B5Circle(37, 10, 2.5, _B5Fill.ok)],
  ),
  'dumbbell-lift-icon': _BespokeV5Spec(
    slug: 'dumbbell-lift-icon',
    title: 'Dumbbell Lift Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'zap',
    hSfx: KSound.clack,
    cSfx: KSound.jump,
    px: 24,
    py: 24,
    base: [_B5Line(14, 38, 34, 38)],
    mover: [_B5Line(14, 24, 34, 24), _B5Rect(11, 14, 5, 20, 2, _B5Fill.accent), _B5Rect(32, 14, 5, 20, 2, _B5Fill.accent), _B5Rect(7, 17, 4, 14, 1.5, _B5Fill.surface), _B5Rect(37, 17, 4, 14, 1.5, _B5Fill.surface)],
  ),
  'parachute-float-icon': _BespokeV5Spec(
    slug: 'parachute-float-icon',
    title: 'Parachute Float Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.swish,
    px: 24,
    py: 14,
    base: [_B5Poly([Offset(10, 22), Offset(14, 12), Offset(24, 9), Offset(34, 12), Offset(38, 22)], true, _B5Fill.accent), _B5Line(24, 9, 24, 22)],
    mover: [_B5Line(12, 22, 22, 32), _B5Line(24, 22, 24, 32), _B5Line(36, 22, 26, 32), _B5Rect(19, 32, 10, 8, 2.5, _B5Fill.surface)],
  ),
  'robot-bot-icon': _BespokeV5Spec(
    slug: 'robot-bot-icon',
    title: 'Robot Bot Icon',
    tier: KIconTier.free,
    motion: 'blink',
    fx: 'zap',
    hSfx: KSound.blip,
    cSfx: KSound.zap,
    px: 24,
    py: 24,
    base: [_B5Line(24, 10, 24, 16), _B5Circle(24, 8.5, 2.2, _B5Fill.accent), _B5Rect(10, 16, 28, 22, 6, _B5Fill.surface), _B5Line(6, 24, 10, 24), _B5Line(38, 24, 42, 24), _B5Line(19, 32, 29, 32)],
    mover: [_B5Circle(18, 24.5, 2.8, _B5Fill.accent), _B5Circle(30, 24.5, 2.8, _B5Fill.accent)],
  ),
  'briefcase-snap-icon': _BespokeV5Spec(
    slug: 'briefcase-snap-icon',
    title: 'Briefcase Snap Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'rays',
    hSfx: KSound.clack,
    cSfx: KSound.click,
    px: 24,
    py: 22,
    base: [_B5Rect(8, 16, 32, 23, 4, _B5Fill.surface), _B5Poly([Offset(18, 16), Offset(18, 11), Offset(30, 11), Offset(30, 16)], false, _B5Fill.none)],
    mover: [_B5Rect(8, 16, 32, 10, 4, _B5Fill.accent), _B5Rect(21, 23, 6, 5, 1.5, _B5Fill.surface)],
  ),
  'earth-planet-icon': _BespokeV5Spec(
    slug: 'earth-planet-icon',
    title: 'Earth Planet Icon',
    tier: KIconTier.free,
    motion: 'spin',
    fx: 'ring',
    hSfx: KSound.space,
    cSfx: KSound.chime,
    px: 24,
    py: 24,
    base: [_B5Circle(24, 24, 15, _B5Fill.surface)],
    mover: [_B5Poly([Offset(14, 18), Offset(21, 15), Offset(24, 20), Offset(19, 26), Offset(14, 24)], true, _B5Fill.ok), _B5Poly([Offset(27, 22), Offset(35, 20), Offset(36, 28), Offset(29, 32), Offset(25, 27)], true, _B5Fill.ok), _B5Circle(22, 33, 2.5, _B5Fill.accent)],
  ),
  'flashlight-beam-icon': _BespokeV5Spec(
    slug: 'flashlight-beam-icon',
    title: 'Flashlight Beam Icon',
    tier: KIconTier.free,
    motion: 'burst',
    fx: 'rays',
    hSfx: KSound.click,
    cSfx: KSound.zap,
    px: 33,
    py: 15,
    base: [_B5Poly([Offset(10, 32), Offset(23, 19), Offset(29, 25), Offset(16, 38)], true, _B5Fill.surface), _B5Poly([Offset(22, 16), Offset(28, 13), Offset(35, 20), Offset(32, 26)], true, _B5Fill.surface), _B5Circle(19, 29, 1.6, _B5Fill.line)],
    mover: [_B5Poly([Offset(30, 14), Offset(41, 8), Offset(40, 19), Offset(34, 18)], true, _B5Fill.accent), _B5Line(34, 8, 36, 5), _B5Line(40, 14, 43, 12)],
  ),
  'isometric-cube-icon': _BespokeV5Spec(
    slug: 'isometric-cube-icon',
    title: 'Isometric Cube Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'sparkles',
    hSfx: KSound.tick,
    cSfx: KSound.pop,
    px: 24,
    py: 18,
    base: [_B5Poly([Offset(10, 18), Offset(24, 25), Offset(24, 40), Offset(10, 33)], true, _B5Fill.surface), _B5Poly([Offset(38, 18), Offset(24, 25), Offset(24, 40), Offset(38, 33)], true, _B5Fill.surface)],
    mover: [_B5Poly([Offset(24, 9), Offset(38, 16.5), Offset(24, 24), Offset(10, 16.5)], true, _B5Fill.accent)],
  ),
  'book-flip-icon': _BespokeV5Spec(
    slug: 'book-flip-icon',
    title: 'Book Flip Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'sparkles',
    hSfx: KSound.flip,
    cSfx: KSound.flip,
    px: 13,
    py: 24,
    base: [_B5Rect(11, 9, 26, 30, 3, _B5Fill.surface), _B5Line(16, 9, 16, 39), _B5Line(11, 34, 37, 34)],
    mover: [_B5Rect(16, 11, 19, 21, 2, _B5Fill.accent), _B5Line(20, 17, 31, 17), _B5Line(20, 22, 28, 22), _B5Poly([Offset(29, 34), Offset(29, 41), Offset(32, 39), Offset(35, 41), Offset(35, 34)], true, _B5Fill.bad)],
  ),
  'laptop-open-icon': _BespokeV5Spec(
    slug: 'laptop-open-icon',
    title: 'Laptop Open Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'rays',
    hSfx: KSound.click,
    cSfx: KSound.chime,
    px: 24,
    py: 22,
    base: [_B5Poly([Offset(6, 34), Offset(11, 31), Offset(37, 31), Offset(42, 34), Offset(40, 37), Offset(8, 37)], true, _B5Fill.surface), _B5Line(20, 34, 28, 34)],
    mover: [_B5Rect(11, 11, 26, 19, 3, _B5Fill.surface), _B5Rect(14, 14, 20, 13, 1.5, _B5Fill.accent), _B5Circle(24, 12.5, 0.9, _B5Fill.line)],
  ),
  'scooter-ride-icon': _BespokeV5Spec(
    slug: 'scooter-ride-icon',
    title: 'Scooter Ride Icon',
    tier: KIconTier.free,
    motion: 'slideX',
    fx: 'rays',
    hSfx: KSound.whoosh,
    cSfx: KSound.swish,
    px: 24,
    py: 26,
    base: [_B5Line(8, 39, 40, 39)],
    mover: [_B5Poly([Offset(28, 12), Offset(33, 12), Offset(35, 32)], false, _B5Fill.none), _B5Poly([Offset(14, 33), Offset(33, 33)], false, _B5Fill.none), _B5Rect(16, 29, 14, 4, 2, _B5Fill.accent), _B5Circle(13, 35, 4, _B5Fill.surface), _B5Circle(35, 35, 4, _B5Fill.surface)],
  ),
  'smartphone-buzz-icon': _BespokeV5Spec(
    slug: 'smartphone-buzz-icon',
    title: 'Smartphone Buzz Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'zap',
    hSfx: KSound.blip,
    cSfx: KSound.bell,
    px: 24,
    py: 24,
    base: [_B5Line(11, 18, 9, 21), _B5Line(37, 18, 39, 21)],
    mover: [_B5Rect(15, 8, 18, 32, 4, _B5Fill.surface), _B5Rect(18, 13, 12, 20, 1.5, _B5Fill.accent), _B5Line(22, 10.5, 26, 10.5), _B5Circle(24, 36.5, 1.4, _B5Fill.line)],
  ),
  'water-drop-icon': _BespokeV5Spec(
    slug: 'water-drop-icon',
    title: 'Water Drop Icon',
    tier: KIconTier.free,
    motion: 'drop',
    fx: 'ring',
    hSfx: KSound.drop,
    cSfx: KSound.splash,
    px: 24,
    py: 26,
    base: [_B5Arc(24, 37, 11, 15, 165)],
    mover: [_B5Poly([Offset(24, 9), Offset(34, 24), Offset(35, 30), Offset(31, 36), Offset(24, 38), Offset(17, 36), Offset(13, 30), Offset(14, 24)], true, _B5Fill.accent), _B5Arc(21, 29, 4, 110, 190)],
  ),
  'sailboat-rock-icon': _BespokeV5Spec(
    slug: 'sailboat-rock-icon',
    title: 'Sailboat Rock Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.splash,
    px: 24,
    py: 33,
    base: [_B5Poly([Offset(8, 38), Offset(14, 36), Offset(20, 38), Offset(26, 36), Offset(32, 38), Offset(40, 36)], false, _B5Fill.none)],
    mover: [_B5Poly([Offset(10, 30), Offset(38, 30), Offset(33, 36), Offset(15, 36)], true, _B5Fill.surface), _B5Line(23, 10, 23, 30), _B5Poly([Offset(23, 11), Offset(35, 27), Offset(23, 27)], true, _B5Fill.accent), _B5Poly([Offset(21, 15), Offset(13, 27), Offset(21, 27)], true, _B5Fill.surface)],
  ),
  'eraser-rub-icon': _BespokeV5Spec(
    slug: 'eraser-rub-icon',
    title: 'Eraser Rub Icon',
    tier: KIconTier.free,
    motion: 'slideX',
    fx: 'sparkles',
    hSfx: KSound.sand,
    cSfx: KSound.swipe,
    px: 24,
    py: 24,
    base: [_B5Line(10, 38, 39, 38)],
    mover: [_B5Poly([Offset(12, 29), Offset(25, 12), Offset(36, 21), Offset(23, 38), Offset(16, 38)], true, _B5Fill.surface), _B5Poly([Offset(20, 19), Offset(25, 12), Offset(36, 21), Offset(31, 28)], true, _B5Fill.accent)],
  ),
  'fan-spin-icon': _BespokeV5Spec(
    slug: 'fan-spin-icon',
    title: 'Fan Spin Icon',
    tier: KIconTier.free,
    motion: 'spin',
    fx: 'ring',
    hSfx: KSound.whoosh,
    cSfx: KSound.swish,
    px: 24,
    py: 24,
    base: [_B5Circle(24, 24, 17, _B5Fill.none)],
    mover: [_B5Circle(24, 14, 5.5, _B5Fill.accent), _B5Circle(34, 24, 5.5, _B5Fill.surface), _B5Circle(24, 34, 5.5, _B5Fill.accent), _B5Circle(14, 24, 5.5, _B5Fill.surface), _B5Circle(24, 24, 3.5, _B5Fill.line)],
  ),
  'fork-knife-icon': _BespokeV5Spec(
    slug: 'fork-knife-icon',
    title: 'Fork Knife Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'sparkles',
    hSfx: KSound.tick,
    cSfx: KSound.ding,
    px: 24,
    py: 26,
    base: [_B5Line(16, 10, 16, 21), _B5Line(12, 10, 12, 18), _B5Line(20, 10, 20, 18), _B5Poly([Offset(12, 18), Offset(16, 22), Offset(20, 18)], false, _B5Fill.none), _B5Line(16, 22, 16, 39)],
    mover: [_B5Poly([Offset(32, 10), Offset(36, 15), Offset(36, 26), Offset(32, 26)], true, _B5Fill.accent), _B5Line(32, 10, 32, 39)],
  ),
  'emoji-smile-icon': _BespokeV5Spec(
    slug: 'emoji-smile-icon',
    title: 'Emoji Smile Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'sparkles',
    hSfx: KSound.boop,
    cSfx: KSound.giggle,
    px: 24,
    py: 24,
    base: [_B5Circle(24, 24, 15, _B5Fill.accent)],
    mover: [_B5Circle(18.5, 20.5, 1.9, _B5Fill.line), _B5Circle(29.5, 20.5, 1.9, _B5Fill.line), _B5Arc(24, 24.5, 7, 25, 155)],
  ),
  'banknote-money-icon': _BespokeV5Spec(
    slug: 'banknote-money-icon',
    title: 'Banknote Money Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'sparkles',
    hSfx: KSound.flip,
    cSfx: KSound.chime,
    px: 24,
    py: 24,
    base: [_B5Rect(9, 17, 30, 19, 3, _B5Fill.surface)],
    mover: [_B5Rect(7, 13, 30, 19, 3, _B5Fill.ok), _B5Circle(22, 22.5, 4.8, _B5Fill.accent), _B5Circle(12, 22.5, 1.3, _B5Fill.line), _B5Circle(32, 22.5, 1.3, _B5Fill.line)],
  ),
  'bed-bounce-icon': _BespokeV5Spec(
    slug: 'bed-bounce-icon',
    title: 'Bed Bounce Icon',
    tier: KIconTier.free,
    motion: 'popUp',
    fx: 'ring',
    hSfx: KSound.squish,
    cSfx: KSound.boing,
    px: 24,
    py: 26,
    base: [_B5Line(8, 16, 8, 37), _B5Line(40, 24, 40, 37), _B5Line(8, 32, 40, 32)],
    mover: [_B5Rect(11, 20, 9, 6, 3, _B5Fill.accent), _B5Rect(11, 25, 29, 7, 2.5, _B5Fill.surface)],
  ),
  'puzzle-snap-icon': _BespokeV5Spec(
    slug: 'puzzle-snap-icon',
    title: 'Puzzle Snap Icon',
    tier: KIconTier.free,
    motion: 'slideX',
    fx: 'sparkles',
    hSfx: KSound.clack,
    cSfx: KSound.pop,
    px: 24,
    py: 24,
    base: [_B5Rect(9, 14, 22, 22, 4, _B5Fill.surface)],
    mover: [_B5Rect(11, 16, 20, 20, 3, _B5Fill.accent), _B5Circle(21, 13, 4, _B5Fill.accent), _B5Circle(34, 26, 4, _B5Fill.accent), _B5Circle(21, 26, 3.2, _B5Fill.surface)],
  ),
  'fuel-can-icon': _BespokeV5Spec(
    slug: 'fuel-can-icon',
    title: 'Fuel Can Icon',
    tier: KIconTier.free,
    motion: 'tilt',
    fx: 'ring',
    hSfx: KSound.pour,
    cSfx: KSound.bubble,
    px: 24,
    py: 34,
    base: [_B5Line(11, 40, 37, 40)],
    mover: [_B5Poly([Offset(13, 18), Offset(22, 12), Offset(35, 12), Offset(35, 38), Offset(13, 38)], true, _B5Fill.bad), _B5Line(13, 15, 18, 10), _B5Rect(23, 15, 8, 3.5, 1.5, _B5Fill.surface), _B5Poly([Offset(24, 22), Offset(28, 28), Offset(24, 33), Offset(20, 28)], true, _B5Fill.accent)],
  ),
  'diamond-sparkle-icon': _BespokeV5Spec(
    slug: 'diamond-sparkle-icon',
    title: 'Diamond Sparkle Icon',
    tier: KIconTier.free,
    motion: 'burst',
    fx: 'sparkles',
    hSfx: KSound.ding,
    cSfx: KSound.sparkle,
    px: 24,
    py: 24,
    base: [_B5Poly([Offset(14, 12), Offset(34, 12), Offset(40, 21), Offset(24, 38), Offset(8, 21)], true, _B5Fill.surface)],
    mover: [_B5Poly([Offset(14, 12), Offset(34, 12), Offset(40, 21), Offset(24, 38), Offset(8, 21)], true, _B5Fill.accent), _B5Line(8, 21, 40, 21), _B5Line(19, 12, 16, 21), _B5Line(29, 12, 32, 21), _B5Line(16, 21, 24, 38), _B5Line(32, 21, 24, 38)],
  ),
  'emoji-laugh-icon': _BespokeV5Spec(
    slug: 'emoji-laugh-icon',
    title: 'Emoji Laugh Icon',
    tier: KIconTier.free,
    motion: 'swing',
    fx: 'sparkles',
    hSfx: KSound.giggle,
    cSfx: KSound.giggle,
    px: 24,
    py: 26,
    base: [_B5Circle(24, 24, 15, _B5Fill.accent)],
    mover: [_B5Poly([Offset(15, 20), Offset(18, 17.5), Offset(21, 20)], false, _B5Fill.none), _B5Poly([Offset(27, 20), Offset(30, 17.5), Offset(33, 20)], false, _B5Fill.none), _B5Poly([Offset(16, 25), Offset(32, 25), Offset(30, 31), Offset(24, 33), Offset(18, 31)], true, _B5Fill.surface)],
  ),
};

class _V5SoundBeat {
  const _V5SoundBeat(this.sfx, {this.delayMs = 0, this.pitchMul = 1.0, this.volume = 0.52});
  final KSound sfx;
  final int delayMs;
  final double pitchMul;
  final double volume;
}

class _V5SoundRecipe {
  const _V5SoundRecipe(this.hover, {this.hoverPitch = 1.12, required this.beats});
  final KSound hover;
  final double hoverPitch;
  final List<_V5SoundBeat> beats;
}

const Map<String, _V5SoundRecipe> _v5SoundRecipes = {
  'saved-check-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.2, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 1.05, volume: 0.54), _V5SoundBeat(KSound.chime, delayMs: 85, pitchMul: 1.15, volume: 0.48)]),
  'message-dots-icon': _V5SoundRecipe(KSound.blip, hoverPitch: 1.15, beats: [_V5SoundBeat(KSound.blip, delayMs: 0, pitchMul: 0.96, volume: 0.48), _V5SoundBeat(KSound.pop, delayMs: 70, pitchMul: 1.12, volume: 0.54), _V5SoundBeat(KSound.ding, delayMs: 145, pitchMul: 1.24, volume: 0.36)]),
  'windmill-spin-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.12, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 0.98, volume: 0.52), _V5SoundBeat(KSound.swish, delayMs: 95, pitchMul: 1.14, volume: 0.46)]),
  'lightbulb-glow-icon': _V5SoundRecipe(KSound.click, hoverPitch: 1.22, beats: [_V5SoundBeat(KSound.click, delayMs: 0, pitchMul: 1.05, volume: 0.5), _V5SoundBeat(KSound.ding, delayMs: 65, pitchMul: 1.18, volume: 0.54), _V5SoundBeat(KSound.sparkle, delayMs: 135, pitchMul: 1.12, volume: 0.44)]),
  'globe-spin-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 1, volume: 0.48), _V5SoundBeat(KSound.space, delayMs: 80, pitchMul: 1.12, volume: 0.44), _V5SoundBeat(KSound.chime, delayMs: 170, pitchMul: 1.15, volume: 0.36)]),
  'toggle-switch-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1.06, volume: 0.52), _V5SoundBeat(KSound.boop, delayMs: 70, pitchMul: 1.2, volume: 0.48)]),
  'feather-quill-icon': _V5SoundRecipe(KSound.swish, hoverPitch: 1.24, beats: [_V5SoundBeat(KSound.swipe, delayMs: 0, pitchMul: 1.08, volume: 0.44), _V5SoundBeat(KSound.sparkle, delayMs: 95, pitchMul: 1.15, volume: 0.48)]),
  'handshake-deal-icon': _V5SoundRecipe(KSound.boop, hoverPitch: 1.08, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 0.96, volume: 0.52), _V5SoundBeat(KSound.pop, delayMs: 90, pitchMul: 1.1, volume: 0.52), _V5SoundBeat(KSound.chime, delayMs: 170, pitchMul: 1.12, volume: 0.44)]),
  'broom-sweep-icon': _V5SoundRecipe(KSound.swipe, hoverPitch: 1.14, beats: [_V5SoundBeat(KSound.sand, delayMs: 0, pitchMul: 1.08, volume: 0.5), _V5SoundBeat(KSound.swish, delayMs: 90, pitchMul: 1.18, volume: 0.48), _V5SoundBeat(KSound.sparkle, delayMs: 175, pitchMul: 1.16, volume: 0.42)]),
  'pushpin-tack-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.26, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1.12, volume: 0.56), _V5SoundBeat(KSound.pop, delayMs: 75, pitchMul: 1, volume: 0.46)]),
  'calculator-tap-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.click, delayMs: 0, pitchMul: 1, volume: 0.52), _V5SoundBeat(KSound.click, delayMs: 65, pitchMul: 1.18, volume: 0.48), _V5SoundBeat(KSound.ding, delayMs: 140, pitchMul: 1.24, volume: 0.42)]),
  'building-tower-icon': _V5SoundRecipe(KSound.blip, hoverPitch: 1.1, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 0.98, volume: 0.5), _V5SoundBeat(KSound.ding, delayMs: 95, pitchMul: 1.16, volume: 0.48)]),
  'glasses-glint-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.24, beats: [_V5SoundBeat(KSound.ding, delayMs: 0, pitchMul: 1.28, volume: 0.48), _V5SoundBeat(KSound.sparkle, delayMs: 80, pitchMul: 1.16, volume: 0.5)]),
  'headset-mic-icon': _V5SoundRecipe(KSound.click, hoverPitch: 1.14, beats: [_V5SoundBeat(KSound.blip, delayMs: 0, pitchMul: 1.06, volume: 0.52), _V5SoundBeat(KSound.chime, delayMs: 85, pitchMul: 1.2, volume: 0.46)]),
  'door-swing-icon': _V5SoundRecipe(KSound.clack, hoverPitch: 1.1, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1, volume: 0.54), _V5SoundBeat(KSound.whoosh, delayMs: 75, pitchMul: 0.96, volume: 0.46), _V5SoundBeat(KSound.ding, delayMs: 165, pitchMul: 1.14, volume: 0.38)]),
  'dog-bone-icon': _V5SoundRecipe(KSound.boop, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.jump, delayMs: 0, pitchMul: 1.06, volume: 0.54), _V5SoundBeat(KSound.pop, delayMs: 90, pitchMul: 1.2, volume: 0.46)]),
  'folded-map-icon': _V5SoundRecipe(KSound.flip, hoverPitch: 1.1, beats: [_V5SoundBeat(KSound.flip, delayMs: 0, pitchMul: 1, volume: 0.52), _V5SoundBeat(KSound.pop, delayMs: 85, pitchMul: 1.16, volume: 0.5)]),
  'ice-cream-scoop-icon': _V5SoundRecipe(KSound.squish, hoverPitch: 1.2, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 1.12, volume: 0.54), _V5SoundBeat(KSound.sparkle, delayMs: 85, pitchMul: 1.18, volume: 0.44)]),
  'lasso-loop-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.22, beats: [_V5SoundBeat(KSound.swish, delayMs: 0, pitchMul: 1.06, volume: 0.52), _V5SoundBeat(KSound.click, delayMs: 110, pitchMul: 1.22, volume: 0.46)]),
  'beach-umbrella-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.15, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 1.08, volume: 0.5), _V5SoundBeat(KSound.splash, delayMs: 90, pitchMul: 1.14, volume: 0.46)]),
  'dumbbell-lift-icon': _V5SoundRecipe(KSound.clack, hoverPitch: 0.92, beats: [_V5SoundBeat(KSound.jump, delayMs: 0, pitchMul: 0.94, volume: 0.54), _V5SoundBeat(KSound.clack, delayMs: 95, pitchMul: 1.08, volume: 0.54)]),
  'parachute-float-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 1.04, volume: 0.5), _V5SoundBeat(KSound.pop, delayMs: 120, pitchMul: 1.12, volume: 0.44)]),
  'robot-bot-icon': _V5SoundRecipe(KSound.blip, hoverPitch: 1.24, beats: [_V5SoundBeat(KSound.blip, delayMs: 0, pitchMul: 1.05, volume: 0.52), _V5SoundBeat(KSound.blip, delayMs: 75, pitchMul: 1.32, volume: 0.5), _V5SoundBeat(KSound.ding, delayMs: 150, pitchMul: 1.18, volume: 0.38)]),
  'briefcase-snap-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.08, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1.02, volume: 0.54), _V5SoundBeat(KSound.click, delayMs: 80, pitchMul: 1.22, volume: 0.46)]),
  'earth-planet-icon': _V5SoundRecipe(KSound.space, hoverPitch: 1.12, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 0.96, volume: 0.48), _V5SoundBeat(KSound.space, delayMs: 85, pitchMul: 1.08, volume: 0.5)]),
  'flashlight-beam-icon': _V5SoundRecipe(KSound.click, hoverPitch: 1.12, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1.1, volume: 0.54), _V5SoundBeat(KSound.sparkle, delayMs: 70, pitchMul: 1.24, volume: 0.48)]),
  'isometric-cube-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 1.04, volume: 0.54), _V5SoundBeat(KSound.clack, delayMs: 85, pitchMul: 1.18, volume: 0.44)]),
  'book-flip-icon': _V5SoundRecipe(KSound.flip, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.flip, delayMs: 0, pitchMul: 1.04, volume: 0.54), _V5SoundBeat(KSound.swipe, delayMs: 85, pitchMul: 1.18, volume: 0.42)]),
  'laptop-open-icon': _V5SoundRecipe(KSound.click, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.click, delayMs: 0, pitchMul: 1.04, volume: 0.5), _V5SoundBeat(KSound.chime, delayMs: 80, pitchMul: 1.12, volume: 0.52)]),
  'scooter-ride-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.2, beats: [_V5SoundBeat(KSound.swish, delayMs: 0, pitchMul: 1.06, volume: 0.5), _V5SoundBeat(KSound.bell, delayMs: 90, pitchMul: 1.28, volume: 0.46)]),
  'smartphone-buzz-icon': _V5SoundRecipe(KSound.blip, hoverPitch: 1.15, beats: [_V5SoundBeat(KSound.boopLow, delayMs: 0, pitchMul: 1.1, volume: 0.52), _V5SoundBeat(KSound.boopLow, delayMs: 75, pitchMul: 1.15, volume: 0.48), _V5SoundBeat(KSound.ding, delayMs: 145, pitchMul: 1.25, volume: 0.46)]),
  'water-drop-icon': _V5SoundRecipe(KSound.drop, hoverPitch: 1.22, beats: [_V5SoundBeat(KSound.drop, delayMs: 0, pitchMul: 1, volume: 0.56), _V5SoundBeat(KSound.splash, delayMs: 85, pitchMul: 1.16, volume: 0.46)]),
  'sailboat-rock-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.1, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 0.98, volume: 0.48), _V5SoundBeat(KSound.splash, delayMs: 95, pitchMul: 1.08, volume: 0.48)]),
  'eraser-rub-icon': _V5SoundRecipe(KSound.sand, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.sand, delayMs: 0, pitchMul: 1, volume: 0.52), _V5SoundBeat(KSound.swipe, delayMs: 85, pitchMul: 1.2, volume: 0.46), _V5SoundBeat(KSound.sparkle, delayMs: 165, pitchMul: 1.18, volume: 0.36)]),
  'fan-spin-icon': _V5SoundRecipe(KSound.whoosh, hoverPitch: 1.24, beats: [_V5SoundBeat(KSound.whoosh, delayMs: 0, pitchMul: 1.1, volume: 0.5), _V5SoundBeat(KSound.swish, delayMs: 80, pitchMul: 1.25, volume: 0.46)]),
  'fork-knife-icon': _V5SoundRecipe(KSound.tick, hoverPitch: 1.32, beats: [_V5SoundBeat(KSound.ding, delayMs: 0, pitchMul: 1.24, volume: 0.52), _V5SoundBeat(KSound.sparkle, delayMs: 90, pitchMul: 1.15, volume: 0.44)]),
  'emoji-smile-icon': _V5SoundRecipe(KSound.boop, hoverPitch: 1.2, beats: [_V5SoundBeat(KSound.pop, delayMs: 0, pitchMul: 1.14, volume: 0.5), _V5SoundBeat(KSound.giggle, delayMs: 75, pitchMul: 1.1, volume: 0.48)]),
  'banknote-money-icon': _V5SoundRecipe(KSound.flip, hoverPitch: 1.16, beats: [_V5SoundBeat(KSound.flip, delayMs: 0, pitchMul: 1.06, volume: 0.48), _V5SoundBeat(KSound.ding, delayMs: 75, pitchMul: 1.24, volume: 0.54), _V5SoundBeat(KSound.sparkle, delayMs: 145, pitchMul: 1.14, volume: 0.42)]),
  'bed-bounce-icon': _V5SoundRecipe(KSound.squish, hoverPitch: 1.08, beats: [_V5SoundBeat(KSound.boing, delayMs: 0, pitchMul: 1.05, volume: 0.54), _V5SoundBeat(KSound.pop, delayMs: 95, pitchMul: 1.15, volume: 0.42)]),
  'puzzle-snap-icon': _V5SoundRecipe(KSound.clack, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.clack, delayMs: 0, pitchMul: 1.05, volume: 0.54), _V5SoundBeat(KSound.pop, delayMs: 70, pitchMul: 1.2, volume: 0.5), _V5SoundBeat(KSound.sparkle, delayMs: 140, pitchMul: 1.15, volume: 0.4)]),
  'fuel-can-icon': _V5SoundRecipe(KSound.pour, hoverPitch: 1.12, beats: [_V5SoundBeat(KSound.pour, delayMs: 0, pitchMul: 1, volume: 0.48), _V5SoundBeat(KSound.bubble, delayMs: 85, pitchMul: 1.14, volume: 0.52)]),
  'diamond-sparkle-icon': _V5SoundRecipe(KSound.ding, hoverPitch: 1.32, beats: [_V5SoundBeat(KSound.ding, delayMs: 0, pitchMul: 1.26, volume: 0.52), _V5SoundBeat(KSound.sparkle, delayMs: 75, pitchMul: 1.18, volume: 0.54), _V5SoundBeat(KSound.chime, delayMs: 155, pitchMul: 1.3, volume: 0.42)]),
  'emoji-laugh-icon': _V5SoundRecipe(KSound.giggle, hoverPitch: 1.18, beats: [_V5SoundBeat(KSound.giggle, delayMs: 0, pitchMul: 1.04, volume: 0.54), _V5SoundBeat(KSound.giggle, delayMs: 105, pitchMul: 1.2, volume: 0.5), _V5SoundBeat(KSound.pop, delayMs: 190, pitchMul: 1.24, volume: 0.36)]),
};

abstract class _BespokeV5Widget extends StatefulWidget {
  const _BespokeV5Widget({
    super.key,
    required this.slug,
    this.size = 56,
    this.label,
    this.onPressed,
    this.sound = true,
  });

  final String slug;
  final double size;
  final String? label;
  final VoidCallback? onPressed;
  final bool sound;

  @override
  State<_BespokeV5Widget> createState() => _BespokeV5State();
}

class _BespokeV5State extends State<_BespokeV5Widget> with SingleTickerProviderStateMixin {
  late final KSprings _s = KSprings(
    vsync: this,
    initial: {'mx': 0, 'my': 0, 'mrot': 0, 'msc': 100, 'bsc': 100, 'fx': 0},
    config: SpringConfig.bouncy,
  );
  double _rotTarget = 0;
  int _hoverIdx = 0;
  int _streak = 0;
  DateTime? _lastTriggerAt;
  final List<Timer> _audioTimers = [];

  static const List<double> _hoverSteps = [0.95, 1.06, 1.15, 1.02];

  _BespokeV5Spec get _spec => _v5Specs[widget.slug]!;

  void _cancelAudioTimers() {
    for (final t in _audioTimers) {
      t.cancel();
    }
    _audioTimers.clear();
  }

  void _playLater(int ms, VoidCallback fn) {
    _audioTimers.add(Timer(Duration(milliseconds: ms), () {
      if (mounted) fn();
    }));
  }

  @override
  void dispose() {
    _cancelAudioTimers();
    _s.dispose();
    super.dispose();
  }

  void _onHover() {
    _s.reducedMotion = kipluoReducedMotion(context);
    final recipe = _v5SoundRecipes[_spec.slug];
    final step = _hoverSteps[_hoverIdx++ % _hoverSteps.length];
    KipluoSound.play(
      recipe?.hover ?? _spec.hSfx,
      at: context,
      pitch: (recipe?.hoverPitch ?? 1.12) * step,
      volume: 0.34,
      componentEnabled: widget.sound,
    );
    switch (_spec.motion) {
      case 'spin':
        _rotTarget += 45;
        _s.animateTo({'mrot': _rotTarget, 'msc': 108, 'fx': 38});
      case 'popUp':
        _s.animateTo({'my': -3.5, 'msc': 108, 'fx': 42});
      case 'slideX':
        _s.animateTo({'mx': 3.5, 'msc': 104, 'fx': 35});
      case 'slideY':
        _s.animateTo({'my': 3.2, 'msc': 105, 'fx': 35});
      case 'swing':
      case 'tilt':
        _s.animateTo({'mrot': -14, 'msc': 106, 'fx': 40});
      case 'drop':
        _s.animateTo({'my': -3, 'bsc': 104, 'fx': 35});
      default:
        _s.animateTo({'msc': 114, 'bsc': 103, 'fx': 45});
    }
  }

  void _onExit() {
    _s.reducedMotion = kipluoReducedMotion(context);
    _s.animateTo({'mx': 0, 'my': 0, 'mrot': _rotTarget, 'msc': 100, 'bsc': 100, 'fx': 0});
  }

  void _onActivate() {
    _s.reducedMotion = kipluoReducedMotion(context);
    _cancelAudioTimers();
    final now = DateTime.now();
    _streak = (_lastTriggerAt != null && now.difference(_lastTriggerAt!).inMilliseconds < 950)
        ? (_streak + 1) % 6
        : 0;
    _lastTriggerAt = now;
    final combo = notePitch(_streak);
    final recipe = _v5SoundRecipes[_spec.slug];
    final beats = recipe?.beats ?? [_V5SoundBeat(_spec.cSfx, volume: 0.62)];
    for (final beat in beats) {
      void play() {
        KipluoSound.play(
          beat.sfx,
          at: context,
          pitch: (beat.pitchMul * combo).clamp(0.5, 2.2),
          volume: beat.volume,
          componentEnabled: widget.sound,
        );
      }
      if (beat.delayMs <= 0) {
        play();
      } else {
        _playLater(beat.delayMs, play);
      }
    }
    switch (_spec.motion) {
      case 'spin':
        _rotTarget += 360;
        _s.set({'msc': 120, 'bsc': 92, 'fx': 100});
        _s.animateTo({'mrot': _rotTarget, 'msc': 100, 'bsc': 100, 'fx': 0});
      case 'popUp':
        _s.set({'my': -9, 'msc': 124, 'bsc': 92, 'fx': 100});
        _s.animateTo({'my': 0, 'msc': 100, 'bsc': 100, 'fx': 0});
      case 'slideX':
        _s.set({'mx': 8, 'msc': 112, 'bsc': 94, 'fx': 100});
        _s.animateTo({'mx': 0, 'msc': 100, 'bsc': 100, 'fx': 0});
      case 'slideY':
        _s.set({'my': 7, 'msc': 114, 'bsc': 92, 'fx': 100});
        _s.animateTo({'my': 0, 'msc': 100, 'bsc': 100, 'fx': 0});
      case 'swing':
      case 'tilt':
        _s.set({'mrot': 26, 'msc': 116, 'bsc': 94, 'fx': 100});
        _s.animateTo({'mrot': 0, 'msc': 100, 'bsc': 100, 'fx': 0});
      case 'drop':
        _s.set({'my': 6, 'msc': 122, 'bsc': 88, 'fx': 100});
        _s.animateTo({'my': 0, 'msc': 100, 'bsc': 100, 'fx': 0});
      default:
        _s.set({'msc': 130, 'bsc': 90, 'fx': 100});
        _s.animateTo({'msc': 100, 'bsc': 100, 'fx': 0});
    }
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final t = KipluoTheme.tokensOf(context);
    return KipluoIconButton(
      label: widget.label ?? _spec.title,
      size: widget.size,
      onHover: _onHover,
      onExit: _onExit,
      onActivate: _onActivate,
      child: SizedBox.square(
        dimension: widget.size * 0.64,
        child: CustomPaint(painter: _BespokeV5Painter(spec: _spec, s: _s, t: t)),
      ),
    );
  }
}

class _BespokeV5Painter extends CustomPainter {
  _BespokeV5Painter({required this.spec, required this.s, required this.t}) : super(repaint: s);
  final _BespokeV5Spec spec;
  final KSprings s;
  final KipluoTokens t;

  Color? _fill(_B5Fill f) => switch (f) {
        _B5Fill.none => null,
        _B5Fill.surface => t.surface,
        _B5Fill.accent => t.iconAccent,
        _B5Fill.ok => t.iconOk,
        _B5Fill.bad => t.iconBad,
        _B5Fill.line => t.line,
      };

  void _drawList(Canvas canvas, List<_B5Shape> list, Paint stroke) {
    for (final sh in list) {
      switch (sh) {
        case _B5Rect():
          final rr = RRect.fromRectAndRadius(Rect.fromLTWH(sh.x, sh.y, sh.w, sh.h), Radius.circular(sh.rx));
          final f = _fill(sh.fill);
          if (f != null) canvas.drawRRect(rr, Paint()..color = f);
          canvas.drawRRect(rr, stroke);
        case _B5Circle():
          final f = _fill(sh.fill);
          if (f != null) canvas.drawCircle(Offset(sh.cx, sh.cy), sh.r, Paint()..color = f);
          canvas.drawCircle(Offset(sh.cx, sh.cy), sh.r, stroke);
        case _B5Line():
          canvas.drawLine(Offset(sh.x1, sh.y1), Offset(sh.x2, sh.y2), stroke);
        case _B5Poly():
          if (sh.pts.isEmpty) continue;
          final path = Path()..moveTo(sh.pts.first.dx, sh.pts.first.dy);
          for (var i = 1; i < sh.pts.length; i++) {
            path.lineTo(sh.pts[i].dx, sh.pts[i].dy);
          }
          if (sh.closed) path.close();
          final f = _fill(sh.fill);
          if (f != null) canvas.drawPath(path, Paint()..color = f);
          canvas.drawPath(path, stroke);
        case _B5Arc():
          final start = sh.startDeg * math.pi / 180;
          final sweep = (sh.endDeg - sh.startDeg) * math.pi / 180;
          canvas.drawArc(Rect.fromCircle(center: Offset(sh.cx, sh.cy), radius: sh.r), start, sweep, false, stroke);
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 48);
    final fx = (s['fx'] / 100).clamp(0.0, 1.0);
    if (fx > 0.04) {
      paintReleaseAura(canvas, const Offset(24, 24), 24, 1.0 - fx, accent: t.accent, line: t.line, rays: 8);
    }
    final stroke = Paint()
      ..color = t.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = t.stroke * 0.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final bs = (s['bsc'] / 100).clamp(0.75, 1.3);
    canvas.save();
    canvas.translate(24, 24);
    canvas.scale(bs);
    canvas.translate(-24, -24);
    _drawList(canvas, spec.base, stroke);
    canvas.restore();

    final ms = (s['msc'] / 100).clamp(0.45, 1.45);
    canvas.save();
    canvas.translate(s['mx'], s['my']);
    canvas.translate(spec.px, spec.py);
    canvas.rotate(s['mrot'] * math.pi / 180);
    canvas.scale(ms);
    canvas.translate(-spec.px, -spec.py);
    _drawList(canvas, spec.mover, stroke);
    canvas.restore();

    canvas.restore();
  }

  @override
  bool shouldRepaint(_BespokeV5Painter old) => true;
}

class KSavedCheckIcon extends _BespokeV5Widget {
  const KSavedCheckIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'saved-check-icon');
}
class KMessageDotsIcon extends _BespokeV5Widget {
  const KMessageDotsIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'message-dots-icon');
}
class KWindmillSpinIcon extends _BespokeV5Widget {
  const KWindmillSpinIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'windmill-spin-icon');
}
class KLightbulbGlowIcon extends _BespokeV5Widget {
  const KLightbulbGlowIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'lightbulb-glow-icon');
}
class KGlobeSpinIcon extends _BespokeV5Widget {
  const KGlobeSpinIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'globe-spin-icon');
}
class KToggleSwitchIcon extends _BespokeV5Widget {
  const KToggleSwitchIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'toggle-switch-icon');
}
class KFeatherQuillIcon extends _BespokeV5Widget {
  const KFeatherQuillIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'feather-quill-icon');
}
class KHandshakeDealIcon extends _BespokeV5Widget {
  const KHandshakeDealIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'handshake-deal-icon');
}
class KBroomSweepIcon extends _BespokeV5Widget {
  const KBroomSweepIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'broom-sweep-icon');
}
class KPushpinTackIcon extends _BespokeV5Widget {
  const KPushpinTackIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'pushpin-tack-icon');
}
class KCalculatorTapIcon extends _BespokeV5Widget {
  const KCalculatorTapIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'calculator-tap-icon');
}
class KBuildingTowerIcon extends _BespokeV5Widget {
  const KBuildingTowerIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'building-tower-icon');
}
class KGlassesGlintIcon extends _BespokeV5Widget {
  const KGlassesGlintIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'glasses-glint-icon');
}
class KHeadsetMicIcon extends _BespokeV5Widget {
  const KHeadsetMicIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'headset-mic-icon');
}
class KDoorSwingIcon extends _BespokeV5Widget {
  const KDoorSwingIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'door-swing-icon');
}
class KDogBoneIcon extends _BespokeV5Widget {
  const KDogBoneIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'dog-bone-icon');
}
class KFoldedMapIcon extends _BespokeV5Widget {
  const KFoldedMapIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'folded-map-icon');
}
class KIceCreamScoopIcon extends _BespokeV5Widget {
  const KIceCreamScoopIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'ice-cream-scoop-icon');
}
class KLassoLoopIcon extends _BespokeV5Widget {
  const KLassoLoopIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'lasso-loop-icon');
}
class KBeachUmbrellaIcon extends _BespokeV5Widget {
  const KBeachUmbrellaIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'beach-umbrella-icon');
}
class KDumbbellLiftIcon extends _BespokeV5Widget {
  const KDumbbellLiftIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'dumbbell-lift-icon');
}
class KParachuteFloatIcon extends _BespokeV5Widget {
  const KParachuteFloatIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'parachute-float-icon');
}
class KRobotBotIcon extends _BespokeV5Widget {
  const KRobotBotIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'robot-bot-icon');
}
class KBriefcaseSnapIcon extends _BespokeV5Widget {
  const KBriefcaseSnapIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'briefcase-snap-icon');
}
class KEarthPlanetIcon extends _BespokeV5Widget {
  const KEarthPlanetIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'earth-planet-icon');
}
class KFlashlightBeamIcon extends _BespokeV5Widget {
  const KFlashlightBeamIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'flashlight-beam-icon');
}
class KIsometricCubeIcon extends _BespokeV5Widget {
  const KIsometricCubeIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'isometric-cube-icon');
}
class KBookFlipIcon extends _BespokeV5Widget {
  const KBookFlipIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'book-flip-icon');
}
class KLaptopOpenIcon extends _BespokeV5Widget {
  const KLaptopOpenIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'laptop-open-icon');
}
class KScooterRideIcon extends _BespokeV5Widget {
  const KScooterRideIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'scooter-ride-icon');
}
class KSmartphoneBuzzIcon extends _BespokeV5Widget {
  const KSmartphoneBuzzIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'smartphone-buzz-icon');
}
class KWaterDropIcon extends _BespokeV5Widget {
  const KWaterDropIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'water-drop-icon');
}
class KSailboatRockIcon extends _BespokeV5Widget {
  const KSailboatRockIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'sailboat-rock-icon');
}
class KEraserRubIcon extends _BespokeV5Widget {
  const KEraserRubIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'eraser-rub-icon');
}
class KFanSpinIcon extends _BespokeV5Widget {
  const KFanSpinIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'fan-spin-icon');
}
class KForkKnifeIcon extends _BespokeV5Widget {
  const KForkKnifeIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'fork-knife-icon');
}
class KEmojiSmileIcon extends _BespokeV5Widget {
  const KEmojiSmileIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'emoji-smile-icon');
}
class KBanknoteMoneyIcon extends _BespokeV5Widget {
  const KBanknoteMoneyIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'banknote-money-icon');
}
class KBedBounceIcon extends _BespokeV5Widget {
  const KBedBounceIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'bed-bounce-icon');
}
class KPuzzleSnapIcon extends _BespokeV5Widget {
  const KPuzzleSnapIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'puzzle-snap-icon');
}
class KFuelCanIcon extends _BespokeV5Widget {
  const KFuelCanIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'fuel-can-icon');
}
class KDiamondSparkleIcon extends _BespokeV5Widget {
  const KDiamondSparkleIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'diamond-sparkle-icon');
}
class KEmojiLaughIcon extends _BespokeV5Widget {
  const KEmojiLaughIcon({super.key, super.size, super.label, super.onPressed, super.sound}) : super(slug: 'emoji-laugh-icon');
}

/// Factory map for building any v5 bespoke icon by slug.
Widget? kipluoBespokeV5BySlug(String slug, {double size = 56, bool sound = true, VoidCallback? onPressed}) {
  if (!_v5Specs.containsKey(slug)) return null;
  return _DynamicV5Icon(slug: slug, size: size, sound: sound, onPressed: onPressed);
}

class _DynamicV5Icon extends _BespokeV5Widget {
  const _DynamicV5Icon({required super.slug, super.size, super.sound, super.onPressed});
}

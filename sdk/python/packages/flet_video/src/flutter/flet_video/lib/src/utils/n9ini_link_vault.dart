import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' as c;
import 'package:cryptography/cryptography.dart' as y;

enum Z {
  a('configuration_error'),
  b('unsupported_version'),
  c('missing_client_id'),
  d('malformed_link'),
  e('version_mismatch'),
  f('bad_token'),
  g('bad_payload'),
  h('invalid_link'),
  i('client_mismatch'),
  j('client_not_bound'),
  k('link_expired');

  const Z(this.w);
  final String w;
}

class X implements Exception {
  X(this.c, this.m);
  final Z c;
  final String m;
  @override
  String toString() => '${c.w}: $m';
}

class I {
  const I(this.u, this.e);
  final String u;
  final DateTime e;
}

const List<int> _sv0 = <int>[24110538, 24110537];
const int _cv = 24110538;

final Uint8List _k1 = Uint8List.fromList(const <int>[
  110,
  57,
  105,
  110,
  105,
  47,
  107,
  101,
  121,
  45,
  115,
  101,
  101,
  100,
  124,
]);
final Uint8List _k2 = Uint8List.fromList(const <int>[124]);
final Uint8List _k3 = Uint8List.fromList(const <int>[
  110,
  57,
  105,
  110,
  105,
  45,
  108,
  105,
  110,
  107,
  118,
  97,
  117,
  108,
  116,
  45,
  115,
  97,
  108,
  116,
]);
final Uint8List _k4 = Uint8List.fromList(const <int>[
  110,
  57,
  105,
  110,
  105,
  45,
  108,
  105,
  110,
  107,
  45,
  118,
]);
final Uint8List _k5 = Uint8List.fromList(const <int>[99, 105, 100, 124]);

final List<String> _cn = <String>[
  String.fromCharCodes(const <int>[110, 57, 105, 110, 105, 45, 97, 112, 112]),
  String.fromCharCodes(const <int>[
    110,
    57,
    105,
    110,
    105,
    45,
    97,
    110,
    100,
    114,
    111,
    105,
    100,
  ]),
  String.fromCharCodes(const <int>[110, 57, 105, 110, 105, 45, 105, 111, 115]),
  String.fromCharCodes(const <int>[110, 57, 105, 110, 105, 45, 119, 101, 98]),
  String.fromCharCodes(const <int>[110, 57, 105, 110, 105, 45, 116, 118]),
];

final List<String> _pf = <String>[
  '',
  String.fromCharCodes(const <int>[
    104,
    116,
    116,
    112,
    115,
    58,
    47,
    47,
    110,
    57,
    105,
    110,
    105,
    118,
    105,
    100,
    101,
    111,
    46,
    99,
    100,
    114,
    47,
  ]),
  String.fromCharCodes(const <int>[
    104,
    116,
    116,
    112,
    58,
    47,
    47,
    110,
    57,
    105,
    110,
    105,
    118,
    105,
    100,
    101,
    111,
    46,
    99,
    100,
    114,
    47,
  ]),
  String.fromCharCodes(const <int>[
    104,
    116,
    116,
    112,
    115,
    58,
    47,
    47,
    49,
    57,
    50,
    46,
    49,
    54,
    56,
    46,
  ]),
  String.fromCharCodes(const <int>[
    104,
    116,
    116,
    112,
    58,
    47,
    47,
    49,
    57,
    50,
    46,
    49,
    54,
    56,
    46,
  ]),
  String.fromCharCodes(const <int>[
    104,
    116,
    116,
    112,
    115,
    58,
    47,
    47,
    49,
    50,
    55,
    46,
    48,
    46,
    48,
    46,
    49,
    58,
  ]),
  String.fromCharCodes(
    const <int>[104, 116, 116, 112, 115, 58, 47, 47],
  ),
  String.fromCharCodes(
    const <int>[104, 116, 116, 112, 58, 47, 47],
  ),
];

Uint8List K(String value, {String encoding = 'utf8'}) {
  try {
    switch (encoding.toLowerCase()) {
      case 'base64':
        return Uint8List.fromList(base64.decode(base64.normalize(value)));
      case 'base64url':
      case 'base64-url':
      case 'urlsafe':
        return Uint8List.fromList(base64Url.decode(base64Url.normalize(value)));
      case 'hex':
        final s = value.replaceAll(RegExp(r'\s+'), '');
        if (s.length.isOdd) throw const FormatException('bad hex');
        final o = Uint8List(s.length ~/ 2);
        for (var i = 0; i < o.length; i++) {
          o[i] = int.parse(s.substring(i * 2, i * 2 + 2), radix: 16);
        }
        return o;
      default:
        return Uint8List.fromList(utf8.encode(value));
    }
  } on X {
    rethrow;
  } catch (e) {
    throw X(Z.a, 'invalid key: $e');
  }
}

class V {
  V({
    required List<int> masterKey,
    this.serverName = 'N9INI-SRV-01',
    this.host = 'n9inivideo.cdr',
    List<int>? supportedVersions,
  })  : _mk = Uint8List.fromList(masterKey),
        _sv = supportedVersions ?? List<int>.from(_sv0) {
    if (masterKey.length < 32) {
      throw X(Z.a, 'master_key must be at least 32 bytes');
    }
    if (host.isEmpty) throw X(Z.a, 'host must not be empty');
    _re = RegExp(
      '^https://${RegExp.escape(host)}/([0-9a-z]{8})/([A-Za-z0-9_-]+)'
      r'\.([a-z0-9]{2,4})$',
    );
  }

  final Uint8List _mk;
  final String serverName;
  final String host;
  final List<int> _sv;
  late final RegExp _re;

  static final y.AesGcm _gc = y.AesGcm.with256bits();

  bool m(String s) => _re.hasMatch(s.trim());

  Future<I> d(
    String url, {
    required String expectedClientId,
    int? expectedVersion,
    bool allowExpired = false,
  }) async {
    final v = expectedVersion ?? _cv;
    if (!_sv.contains(v)) throw X(Z.b, 'unsupported version');
    if (expectedClientId.isEmpty) {
      throw X(Z.c, 'expected_client_id is required');
    }
    final m = _re.firstMatch(url.trim());
    if (m == null) throw X(Z.d, 'malformed link');
    return _dd(m.group(1)!, m.group(2)!, expectedClientId, v, allowExpired);
  }

  Future<I> _dd(
    String seg,
    String tok,
    String cid,
    int ver,
    bool ae,
  ) async {
    late _P p;
    late int v;
    late _Q k;

    try {
      final r = _b(tok);
      if (r.length < 29) throw _bt;
      final h = _rv(r);
      v = h.value;
      final o = h.next;
      if (v != ver || !_sv.contains(v)) throw X(Z.e, 'version mismatch');
      final n = r.sublist(o, o + 12);
      final ct = r.sublist(o + 12);
      if (n.length != 12 || ct.length < 16) throw _bt;
      k = _dk(v);
      final un = _x(ct, k.v, n);
      final aad = Uint8List.fromList(<int>[..._uv(v), ...utf8.encode(seg)]);
      final t = un.length - 16;
      final box = y.SecretBox(
        un.sublist(0, t),
        nonce: n,
        mac: y.Mac(un.sublist(t)),
      );
      final body = await _gc.decrypt(
        box,
        secretKey: y.SecretKey(k.e),
        aad: aad,
      );
      final inf = const ZLibDecoder().decodeBytes(body, raw: true);
      p = _up(inf);
    } on X {
      rethrow;
    } catch (_) {
      throw X(Z.h, 'invalid or tampered link');
    }

    if (p.c != null) {
      if (!_eq(utf8.encode(p.c!), utf8.encode(cid))) {
        throw X(Z.i, 'link was issued for a different client');
      }
    } else if (p.h != null) {
      final w = _h256(k.m, <int>[..._k5, ...utf8.encode(cid)]).sublist(0, 6);
      if (!_eq(w, p.h!)) {
        throw X(Z.i, 'link was issued for a different client');
      }
    } else {
      throw X(Z.j, 'link is not bound to a client');
    }

    final e = DateTime.fromMillisecondsSinceEpoch(p.e * 1000, isUtc: true);
    if (!ae && DateTime.now().toUtc().isAfter(e)) {
      throw X(Z.k, 'link expired at ${_ts(e)}');
    }

    return I(p.u, e);
  }

  _Q _dk(int v) {
    final vb = _uv(v);
    final seed =
        _h512(_mk, <int>[..._k1, ...vb, ..._k2, ...utf8.encode(serverName)]);
    final okm = _hk(
      ikm: seed,
      salt: _k3,
      info: <int>[..._k4, ...vb],
      length: 96,
    );
    return _Q(okm.sublist(0, 32), okm.sublist(32, 64), okm.sublist(64, 96));
  }

  _P _up(List<int> b) {
    try {
      if (b.length < 5) throw _bp;
      final f = b[0];
      final e = _u32(b, 1);
      var i = 5;
      String? cf;

      if ((f & 8) != 0) {
        if ((f & 64) != 0) {
          _rq(b, i, 1);
          final n = b[i++];
          _rq(b, i, n);
          cf = utf8.decode(b.sublist(i, i + n));
          i += n;
        } else {
          _rq(b, i, 1);
          final n = b[i++];
          if (n < 0 || n >= _cn.length) throw _bp;
          cf = _cn[n];
        }
      }

      String? cid;
      Uint8List? ch;
      final md = (f >> 4) & 3;
      if (md == 1) {
        _rq(b, i, 1);
        final n = b[i++];
        _rq(b, i, n);
        cid = utf8.decode(b.sublist(i, i + n));
        i += n;
      } else if (md == 2) {
        _rq(b, i, 6);
        ch = Uint8List.fromList(b.sublist(i, i + 6));
        i += 6;
      }

      _rq(b, i, 2);
      final n = (b[i] << 8) | b[i + 1];
      i += 2;
      _rq(b, i, n);
      final u = utf8.decode(b.sublist(i, i + n));
      i += n;
      if (i != b.length) throw X(Z.g, 'trailing bytes');

      final pi = f & 7;
      if (pi < 0 || pi >= _pf.length) throw _bp;
      return _P(e, cf, cid, ch, '${_pf[pi]}$u');
    } on X {
      rethrow;
    } catch (_) {
      throw _bp;
    }
  }

  static X get _bt => X(Z.f, 'bad token');
  static X get _bp => X(Z.g, 'bad payload');

  static void _rq(List<int> b, int o, int n) {
    if (o < 0 || n < 0 || o + n > b.length) throw _bp;
  }

  static Uint8List _b(String v) {
    return Uint8List.fromList(base64Url.decode(base64Url.normalize(v)));
  }

  static int _u32(List<int> b, int o) {
    _rq(b, o, 4);
    return (b[o] << 24) | (b[o + 1] << 16) | (b[o + 2] << 8) | b[o + 3];
  }

  static Uint8List _uv(int v) {
    if (v < 0) throw X(Z.f, 'version must be non-negative');
    final o = <int>[];
    var r = v;
    while (true) {
      final x = r & 127;
      r >>= 7;
      if (r != 0) {
        o.add(x | 128);
      } else {
        o.add(x);
        return Uint8List.fromList(o);
      }
    }
  }

  static ({int value, int next}) _rv(List<int> b) {
    var v = 0;
    var s = 0;
    var i = 0;
    while (true) {
      if (i >= b.length) throw X(Z.f, 'truncated version');
      final x = b[i++];
      v |= (x & 127) << s;
      if ((x & 128) == 0) return (value: v, next: i);
      s += 7;
      if (s > 63) throw X(Z.f, 'version too large');
    }
  }

  static List<int> _h256(List<int> k, List<int> d) {
    return c.Hmac(c.sha256, k).convert(d).bytes;
  }

  static List<int> _h512(List<int> k, List<int> d) {
    return c.Hmac(c.sha512, k).convert(d).bytes;
  }

  static Uint8List _hk({
    required List<int> ikm,
    required List<int> salt,
    required List<int> info,
    required int length,
  }) {
    final prk = _h256(salt, ikm);
    final o = <int>[];
    var t = <int>[];
    var i = 1;
    while (o.length < length) {
      t = _h256(prk, <int>[...t, ...info, i]);
      o.addAll(t);
      i++;
    }
    return Uint8List.fromList(o.sublist(0, length));
  }

  static Uint8List _ks(List<int> k, List<int> n, int size) {
    final o = <int>[];
    var i = 0;
    while (o.length < size) {
      final q = Uint8List(4)..buffer.asByteData().setUint32(0, i, Endian.big);
      o.addAll(_h512(k, <int>[...n, ...q]));
      i++;
    }
    return Uint8List.fromList(o.sublist(0, size));
  }

  static Uint8List _x(List<int> d, List<int> k, List<int> n) {
    final s = _ks(k, n, d.length);
    final o = Uint8List(d.length);
    for (var i = 0; i < d.length; i++) {
      o[i] = d[i] ^ s[i];
    }
    return o;
  }

  static bool _eq(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var d = 0;
    for (var i = 0; i < a.length; i++) {
      d |= a[i] ^ b[i];
    }
    return d == 0;
  }

  static String _ts(DateTime v) {
    final u = v.toUtc();
    String p(int n) => n.toString().padLeft(2, '0');
    return '${u.year.toString().padLeft(4, '0')}-${p(u.month)}-${p(u.day)}'
        'T${p(u.hour)}:${p(u.minute)}:${p(u.second)}+00:00';
  }
}

class _Q {
  const _Q(this.e, this.m, this.v);
  final Uint8List e;
  final Uint8List m;
  final Uint8List v;
}

class _P {
  const _P(this.e, this.f, this.c, this.h, this.u);
  final int e;
  final String? f;
  final String? c;
  final Uint8List? h;
  final String u;
}

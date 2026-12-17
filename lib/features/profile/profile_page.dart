import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/api_client.dart';
import '../../core/providers.dart';
import '../../core/theme.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});
  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  late final _nama = TextEditingController(text: ref.read(authProvider).user!.nama);
  final _lama = TextEditingController();
  final _baru = TextEditingController();
  final _konfirm = TextEditingController();
  bool _busyNama = false, _busyPw = false, _hide = true;

  @override
  void dispose() {
    _nama.dispose();
    _lama.dispose();
    _baru.dispose();
    _konfirm.dispose();
    super.dispose();
  }

  Future<void> _saveName() async {
    final n = _nama.text.trim();
    if (n.length < 2) return snack(context, 'Nama minimal 2 karakter', error: true);
    setState(() => _busyNama = true);
    try {
      await ref.read(authProvider.notifier).updateName(n);
      if (mounted) snack(context, 'Nama diperbarui');
    } catch (e) {
      if (mounted) snack(context, errMsg(e), error: true);
    } finally {
      if (mounted) setState(() => _busyNama = false);
    }
  }

  Future<void> _savePw() async {
    if (_lama.text.isEmpty || _baru.text.isEmpty) return snack(context, 'Isi password lama & baru', error: true);
    if (_baru.text.length < 6) return snack(context, 'Password baru minimal 6 karakter', error: true);
    if (_baru.text != _konfirm.text) return snack(context, 'Konfirmasi password tidak cocok', error: true);
    setState(() => _busyPw = true);
    try {
      await ref.read(authProvider.notifier).changePassword(_lama.text, _baru.text);
      if (!mounted) return;
      _lama.clear();
      _baru.clear();
      _konfirm.clear();
      snack(context, 'Password berhasil diganti');
    } catch (e) {
      if (mounted) snack(context, errMsg(e), error: true);
    } finally {
      if (mounted) setState(() => _busyPw = false);
    }
  }

  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Keluar')),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst); // tutup halaman profil dulu
    ref.read(authProvider.notifier).logout();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    if (user == null) return const SizedBox.shrink();
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(children: [
              CircleAvatar(
                radius: 42, backgroundColor: mmBlue,
                child: Text(user.initials, style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(height: 12),
              Text(user.nama, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              Text('@${user.username}', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 10),
              Chip(
                avatar: Icon(user.isAdmin ? Icons.admin_panel_settings : Icons.badge_outlined, size: 18, color: user.isAdmin ? mmBlue : mmGreen),
                label: Text(user.isAdmin ? 'Admin (Apoteker / Kepala Gudang)' : 'Staff (Petugas Apotek / Kasir)'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Ubah Nama', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              TextField(controller: _nama, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Nama lengkap', prefixIcon: Icon(Icons.person_outline))),
              const SizedBox(height: 12),
              FilledButton(onPressed: _busyNama ? null : _saveName, child: _busyNama ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Simpan Nama')),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Ganti Password', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              TextField(controller: _lama, obscureText: _hide, decoration: InputDecoration(
                labelText: 'Password lama', prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(icon: Icon(_hide ? Icons.visibility_off : Icons.visibility), onPressed: () => setState(() => _hide = !_hide)),
              )),
              const SizedBox(height: 12),
              TextField(controller: _baru, obscureText: _hide, decoration: const InputDecoration(labelText: 'Password baru (min. 6 karakter)', prefixIcon: Icon(Icons.lock_reset))),
              const SizedBox(height: 12),
              TextField(controller: _konfirm, obscureText: _hide, decoration: const InputDecoration(labelText: 'Konfirmasi password baru', prefixIcon: Icon(Icons.lock_reset))),
              const SizedBox(height: 12),
              FilledButton(onPressed: _busyPw ? null : _savePw, child: _busyPw ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Ganti Password')),
            ]),
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: _logout,
          icon: const Icon(Icons.logout, color: mmDanger),
          label: const Text('Keluar', style: TextStyle(color: mmDanger)),
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48), side: const BorderSide(color: mmDanger)),
        ),
      ]),
    );
  }
}

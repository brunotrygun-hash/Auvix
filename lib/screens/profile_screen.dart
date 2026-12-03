import 'package:flutter/material.dart';

import '../services/user_preferences.dart';
import '../services/gamification_service.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../theme/auvix_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<String> _avatarAssets = [
    'assets/avatars/avatar_01.png',
    'assets/avatars/avatar_02.png',
    'assets/avatars/avatar_03.png',
    'assets/avatars/avatar_04.png',
    'assets/avatars/avatar_05.png',
    'assets/avatars/avatar_06.png',
    'assets/avatars/avatar_07.png',
    'assets/avatars/avatar_08.png',
    'assets/avatars/avatar_09.png',
    'assets/avatars/avatar_10.png',
    'assets/avatars/avatar_11.png',
    'assets/avatars/avatar_12.png',
  ];

  int _selectedAvatar = 0;
  String _name = '';
  bool _loading = true;
  bool _sendingReset = false;
  bool _savingName = false;
  GamificationSummary? _gamification;
  bool _loadingGamification = true;

  User? get _user => Supabase.instance.client.auth.currentUser;

  String get _storageKey {
    final userId = _user?.id ?? 'unknown';
    return 'auvix_profile_avatar_$userId';
  }

  @override
  void initState() {
    super.initState();
    _loadAvatar();
    _loadName();
    _loadGamification();
  }

  Future<void> _loadGamification() async {
    try {
      final summary = await GamificationService.load();
      if (!mounted) return;
      setState(() {
        _gamification = summary;
        _loadingGamification = false;
      });
    } catch (error) {
      print('AMBUX: erro ao carregar gamificação: $error');
      if (!mounted) return;
      setState(() => _loadingGamification = false);
    }
  }

  Future<void> _loadName() async {
    final savedName = _user?.userMetadata?['full_name'];
    if (!mounted) return;
    setState(() {
      _name = savedName is String ? savedName.trim() : '';
    });
  }

  Future<void> _editName() async {
    final controller = TextEditingController(text: _name);
    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AuvixTheme.surface,
        title: const Text('Seu nome'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Nome'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.pop(dialogContext, controller.text.trim()),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (newName == null) return;
    if (newName.isEmpty) {
      _showMessage('Informe um nome válido.');
      return;
    }
    if (_user == null) return;
    setState(() => _savingName = true);
    try {
      await Supabase.instance.client.auth.updateUser(
        UserAttributes(data: {'full_name': newName}),
      );
      if (!mounted) return;
      setState(() => _name = newName);
      _showMessage('Nome atualizado com sucesso!');
    } on AuthException catch (error) {
      if (mounted) _showMessage('Não foi possível salvar: ${error.message}');
    } catch (_) {
      if (mounted) _showMessage('Erro ao salvar o nome. Tente novamente.');
    } finally {
      if (mounted) setState(() => _savingName = false);
    }
  }

  Future<void> _loadAvatar() async {
    final preferences = await UserPreferences.getInstance();
    final savedAvatar = preferences.getInt(_storageKey);

    final hasValidSavedAvatar =
        savedAvatar != null &&
        savedAvatar >= 0 &&
        savedAvatar < _avatarAssets.length;

    var selectedAvatar = hasValidSavedAvatar ? savedAvatar! : 0;

    final user = Supabase.instance.client.auth.currentUser;

    if (user != null) {
      try {
        final client = Supabase.instance.client;

        final profile = await client
            .from('auvix_video_profiles')
            .select('avatar_index')
            .eq('user_id', user.id)
            .maybeSingle();

        if (profile == null) {
          final metadataName = user.userMetadata?['full_name'];

          await client.from('auvix_video_profiles').insert({
            'user_id': user.id,
            'display_name':
                metadataName is String && metadataName.trim().isNotEmpty
                ? metadataName.trim()
                : 'Investidor AMBUX',
            'avatar_index': selectedAvatar,
          });
        } else {
          final remoteAvatar = profile['avatar_index'];

          if (remoteAvatar is int &&
              remoteAvatar >= 0 &&
              remoteAvatar < _avatarAssets.length) {
            if (remoteAvatar == 0 && hasValidSavedAvatar && savedAvatar != 0) {
              final migrated = await client
                  .from('auvix_video_profiles')
                  .update({'avatar_index': savedAvatar})
                  .eq('user_id', user.id)
                  .select('avatar_index')
                  .maybeSingle();

              selectedAvatar = migrated == null ? remoteAvatar : savedAvatar!;
            } else {
              selectedAvatar = remoteAvatar;
            }
          }
        }

        await preferences.setInt(_storageKey, selectedAvatar);
      } catch (error) {
        print('AMBUX: não foi possível sincronizar o avatar: $error');
      }
    }

    if (!mounted) return;

    setState(() {
      _selectedAvatar = selectedAvatar;
      _loading = false;
    });
  }

  Future<void> _saveAvatar(int index) async {
    if (index < 0 || index >= _avatarAssets.length) {
      _showMessage('Avatar inválido.');
      return;
    }

    final preferences = await UserPreferences.getInstance();
    await preferences.setInt(_storageKey, index);

    if (!mounted) return;
    setState(() => _selectedAvatar = index);

    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) {
        throw StateError('Usuário não autenticado.');
      }

      final updatedProfile = await Supabase.instance.client
          .from('auvix_video_profiles')
          .update({'avatar_index': index})
          .eq('user_id', user.id)
          .select('user_id')
          .maybeSingle();

      if (updatedProfile == null) {
        throw StateError('Perfil não encontrado no Supabase.');
      }

      if (!mounted) return;
      _showMessage('Avatar sincronizado com sucesso!');
    } catch (error) {
      if (!mounted) return;
      _showMessage(
        'Avatar salvo neste aparelho, mas não foi sincronizado. '
        'Tente novamente.',
      );
      print('AMBUX: erro ao salvar avatar no Supabase: $error');
    }
  }

  Future<void> _chooseAvatar() async {
    int temporarySelection = _selectedAvatar;

    final result = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: AuvixTheme.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, updateSheet) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AuvixTheme.muted,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Escolha seu avatar',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Selecione uma opção para representar seu perfil.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AuvixTheme.muted),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      height: 220,
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: _avatarAssets.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                            ),
                        itemBuilder: (context, index) {
                          final selected = temporarySelection == index;

                          return InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () {
                              updateSheet(() => temporarySelection = index);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AuvixTheme.surface2,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: selected
                                      ? AuvixTheme.accent
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Image.asset(
                                      _avatarAssets[index],
                                      fit: BoxFit.contain,
                                      width: 50,
                                      height: 50,
                                    ),
                                  ),
                                  if (selected)
                                    const Positioned(
                                      right: 5,
                                      top: 5,
                                      child: Icon(
                                        Icons.check_circle,
                                        color: AuvixTheme.accent,
                                        size: 17,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.of(sheetContext).pop(temporarySelection),
                        child: const Text('Confirmar avatar'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      await _saveAvatar(result);
    }
  }

  Future<void> _sendPasswordReset() async {
    final email = _user?.email;

    if (email == null || email.isEmpty) {
      _showMessage('Não foi possível identificar o e-mail da conta.');
      return;
    }

    setState(() => _sendingReset = true);

    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        email,
        redirectTo: 'com.example.auvix://login-callback',
      );

      if (!mounted) return;

      _showMessage('Enviamos as instruções de redefinição para $email.');
    } on AuthException catch (error) {
      if (!mounted) return;
      _showMessage(
        'Não foi possível solicitar a redefinição: ${error.message}',
      );
    } catch (_) {
      if (!mounted) return;
      _showMessage('Erro ao solicitar a redefinição. Tente novamente.');
    } finally {
      if (mounted) {
        setState(() => _sendingReset = false);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _profileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return Card(
      color: AuvixTheme.surface,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        leading: Icon(icon, color: AuvixTheme.accent, size: 26),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AuvixTheme.muted),
        ),
        trailing: trailing ?? const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }

  Widget _buildGamificationCard() {
    if (_loadingGamification) {
      return const Card(
        color: AuvixTheme.surface,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final summary = _gamification;
    if (summary == null) return const SizedBox.shrink();

    final progress = summary.levelProgress.clamp(0.0, 1.0).toDouble();

    return Card(
      color: AuvixTheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SUA EVOLUÇÃO',
              style: TextStyle(
                color: AuvixTheme.muted,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Nível ${summary.level}',
                  style: const TextStyle(
                    color: AuvixTheme.accent,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${summary.xp} XP',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: AuvixTheme.surface2,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AuvixTheme.accent,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${summary.xpInLevel}/${summary.xpForNextLevel} XP para o próximo nível',
              style: const TextStyle(color: AuvixTheme.muted, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _gamificationStat(
                    '${summary.completedLessons}/${summary.totalLessons}',
                    'Aulas concluídas',
                  ),
                ),
                Expanded(
                  child: _gamificationStat(
                    '${summary.completedModules}',
                    'Módulos completos',
                  ),
                ),
              ],
            ),
            if (summary.badges.isNotEmpty) ...[
              const SizedBox(height: 18),
              const Text(
                'CONQUISTAS',
                style: TextStyle(
                  color: AuvixTheme.muted,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: summary.badges.map((badge) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AuvixTheme.surface2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AuvixTheme.accent.withOpacity(0.35),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          badge.assetPath,
                          width: 52,
                          height: 52,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          badge.title,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _gamificationStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AuvixTheme.accent,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AuvixTheme.muted, fontSize: 11),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = _user?.email ?? 'E-mail não disponível';

    return Scaffold(
      backgroundColor: AuvixTheme.background,
      appBar: AppBar(title: const Text('Meu Perfil')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 112,
                        height: 112,
                        decoration: BoxDecoration(
                          color: AuvixTheme.surface2,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AuvixTheme.accent,
                            width: 2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: ClipOval(
                          child: Image.asset(
                            _avatarAssets[_selectedAvatar],
                            width: 108,
                            height: 108,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _name.isEmpty ? 'Minha conta' : _name,

                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      OutlinedButton.icon(
                        onPressed: _savingName ? null : _editName,
                        icon: const Icon(Icons.edit_rounded),
                        label: Text(
                          _name.isEmpty ? 'Adicionar nome' : 'Editar nome',
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        email,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AuvixTheme.muted),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: AuvixTheme.accent,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Conta conectada',
                            style: TextStyle(
                              color: AuvixTheme.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      OutlinedButton.icon(
                        onPressed: _chooseAvatar,
                        icon: const Icon(Icons.edit_rounded),
                        label: const Text('Alterar avatar'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AuvixTheme.accent,
                          side: const BorderSide(color: AuvixTheme.accent),
                          minimumSize: const Size(190, 48),
                        ),
                      ),
                    ],
                  ),
                ),
                _buildGamificationCard(),
                const SizedBox(height: 30),
                const Text(
                  'DADOS DA CONTA',
                  style: TextStyle(
                    color: AuvixTheme.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                _profileOption(
                  icon: Icons.email_outlined,
                  title: 'E-mail cadastrado',
                  subtitle: email,
                  trailing: const Icon(
                    Icons.verified_user_outlined,
                    color: AuvixTheme.accent,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'SEGURANÇA',
                  style: TextStyle(
                    color: AuvixTheme.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                _profileOption(
                  icon: Icons.lock_outline_rounded,
                  title: 'Redefinir senha',
                  subtitle: 'Receba um link no seu e-mail',
                  onTap: _sendingReset ? null : _sendPasswordReset,
                  trailing: _sendingReset
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right_rounded),
                ),
                const SizedBox(height: 10),
                _profileOption(
                  icon: Icons.shield_outlined,
                  title: 'Segurança da conta',
                  subtitle: 'Sua conta é protegida pelo Supabase',
                  onTap: () {
                    _showMessage(
                      'A autenticação da conta é gerenciada pelo Supabase.',
                    );
                  },
                ),
              ],
            ),
    );
  }
}

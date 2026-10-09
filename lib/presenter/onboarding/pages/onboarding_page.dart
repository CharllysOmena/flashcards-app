import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flashcards/presenter/shared/widgets/panel_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/onboarding_bloc.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.destination});

  final String destination;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();

  static const _pages = [
    (
      title: 'Cadastre suas palavras',
      lead: 'Anote a palavra e a tradução. Tudo fica guardado só no seu aparelho, sem conta nem login.',
    ),
    (
      title: 'Vire o card e confira',
      lead: 'Tente lembrar a tradução, vire o card e diga se acertou. Uma sessão leva um ou dois minutos.',
    ),
    (
      title: 'Agende seus treinos',
      lead: 'Escolha os dias, o horário e as palavras. A notificação avisa e abre o treino direto.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (previous, current) => current.completed,
      listener: (context, state) => context.go(widget.destination),
      builder: (context, state) {
        final isLast = state.page == OnboardingBloc.pageCount - 1;
        final bloc = context.read<OnboardingBloc>();
        return Scaffold(
          backgroundColor: AppColors.panel,
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 56,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 28, right: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'verso',
                          style: AppText.serif(24, tracking: -0.02),
                        ),
                        if (!isLast)
                          GhostButton(
                            label: 'Pular',
                            onPressed: () =>
                                bloc.add(const OnboardingEvent.completed()),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: OnboardingBloc.pageCount,
                    onPageChanged: (page) =>
                        bloc.add(OnboardingEvent.pageChanged(page)),
                    itemBuilder: (context, index) => _OnboardingSlide(
                      illustration: switch (index) {
                        0 => const _WordsIllustration(),
                        1 => const _CardsIllustration(),
                        _ => const _ReminderIllustration(),
                      },
                      title: _pages[index].title,
                      lead: _pages[index].lead,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < OnboardingBloc.pageCount; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == state.page ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == state.page
                                ? AppColors.deepGreen
                                : AppColors.line,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: PrimaryButton(
                    label: isLast ? 'Começar' : 'Continuar',
                    onPressed: () {
                      if (isLast) {
                        bloc.add(const OnboardingEvent.completed());
                        return;
                      }
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.illustration,
    required this.title,
    required this.lead,
  });

  final Widget illustration;
  final String title;
  final String lead;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: FittedBox(fit: BoxFit.scaleDown, child: illustration),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppText.serif(32, lineHeight: 38, tracking: -0.02),
              ),
              const SizedBox(height: 12),
              Text(
                lead,
                textAlign: TextAlign.center,
                style: AppText.sans(
                  16,
                  lineHeight: 24,
                  color: AppColors.inkSoft,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniField extends StatelessWidget {
  const _MiniField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppText.sans(
              12,
              weight: FontWeight.w600,
              color: AppColors.inkSoft,
            ),
          ),
          const SizedBox(height: 2),
          Text(value, style: AppText.serif(26)),
        ],
      ),
    );
  }
}

class _WordsIllustration extends StatelessWidget {
  const _WordsIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _MiniField(label: 'Palavra', value: 'lighthouse'),
          const SizedBox(height: 14),
          const _MiniField(label: 'Tradução', value: 'farol'),
          const SizedBox(height: 14),
          Container(
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.deepGreen,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Text(
              'Salvar',
              style: AppText.sans(
                15,
                weight: FontWeight.w700,
                color: AppColors.lightText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardsIllustration extends StatelessWidget {
  const _CardsIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 280,
      child: Stack(
        children: [
          Positioned(
            left: 66,
            top: 6,
            child: Transform.rotate(
              angle: 0.122,
              child: Container(
                width: 200,
                height: 250,
                decoration: BoxDecoration(
                  color: AppColors.deepGreen,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'thorough',
                      style: AppText.serif(
                        13,
                        color: AppColors.lightTextSoft,
                        weight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'minucioso',
                      style: AppText.serif(
                        30,
                        tracking: -0.02,
                        color: AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 34,
            top: 22,
            child: Transform.rotate(
              angle: -0.087,
              child: Container(
                width: 200,
                height: 250,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.panel,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: AppShadows.soft,
                ),
                child: Text(
                  'thorough',
                  style: AppText.serif(34, tracking: -0.02),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReminderIllustration extends StatelessWidget {
  const _ReminderIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 310,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.background,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(19, 14, 16, 14),
                  child: Row(
                    children: [
                      const IconBlock(
                        icon: Icons.notifications_none_rounded,
                        backgroundColor: AppColors.confirmBackground,
                        foregroundColor: AppColors.deepGreen,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '08:00',
                              style: AppText.serif(
                                28,
                                lineHeight: 30,
                                tracking: -0.02,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'seg qua sex · 10 palavras',
                              style: AppText.sans(13, color: AppColors.inkSoft),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: 3,
                  child: ColoredBox(color: AppColors.confirm),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            margin: const EdgeInsets.only(left: 22),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.panel,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(AppRadius.chip),
              boxShadow: AppShadows.soft,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'verso',
                      style: AppText.sans(
                        12,
                        weight: FontWeight.w600,
                        color: AppColors.inkSoft,
                      ),
                    ),
                    Text(
                      'agora',
                      style: AppText.sans(
                        12,
                        weight: FontWeight.w600,
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Hora de treinar',
                  style: AppText.sans(15, weight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  '10 palavras esperando por você',
                  style: AppText.sans(14, color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

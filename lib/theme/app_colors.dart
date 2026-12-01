import 'package:flutter/material.dart';

/// Shared visual tokens for LifeCraft screens and components.
abstract final class AppColors {
  // ==========================================
  // LIGHT THEME
  // ==========================================

  static const background = Color(0xFFF7F8FE);
  static const surface = Colors.white;
  static const primary = Color(0xFF4338CA);
  static const primarySoft = Color(0xFFE2E8FF);
  static const selection = Color(0xFFDCE8FF);
  static const searchSurface = Color(0xFFEEF2FF);
  static const lavender = Color(0xFFE7E5FF);
  static const avatarSurface = Color(0xFFE0E7FF);
  static const paleLavender = Color(0xFFDAD6FF);
  static const textPrimary = Color(0xFF17243A);
  static const textMuted = Color(0xFF6C6D7D);
  static const border = Color(0xFFE2E4EF);
  static const progressTrack = Color(0xFFEAEAF0);
  static const doneSurface = Color(0xFFF4F5FF);
  static const inputSurface = Color(0xFFF8F9FC);
  static const danger = Color(0xFFB91C1C);
  static const dangerSoft = Color(0xFFFFD9D6);
  static const warning = Color(0xFF8A5A00);
  static const warningSoft = Color(0xFFFFF1C9);
  static const success = Color(0xFF2E8B57);
  static const successSoft = Color(0xFFE4F4EA);
  static const flowSurface = Color(0xFFE3ECFF);
  static const priorityMedium = Color(0xFFFF9800);
  static const priorityLow = Color(0xFFDBEAFE);
  static const completion = Color(0xFF006344);
  static const progressBackground = Color(0xFFC8D9F8);
  static const dangerSurface = Color(0xFFFFF7F7);
  // Task priority badges
  static const priorityHigh = Color(0xFFB91C1C);
  static const onPriorityHigh = Color(0xFFFFFFFF);
  static const onPriorityMedium = Color(0xFF422006);
  static const onPriorityLow = Color(0xFF1E40AF);

  // Completion indicator
  static const onCompletion = Color(0xFFFFFFFF);

  // Shared visual tokens
  static const cardShadow = Color(0x08000000);
  static const transparent = Colors.transparent;

  // ==========================================
  // DARK THEME
  // ==========================================

  static const darkBackground = Color(0xFF0F172A);
  static const darkSurface = Color(0xFF1E293B);
  static const darkPrimary = Color(0xFFA5B4FC);
  static const darkPrimarySoft = Color(0xFF312E81);
  static const darkSelection = Color(0xFF373078);
  static const darkSearchSurface = Color(0xFF263349);
  static const darkLavender = Color(0xFF37305E);
  static const darkAvatarSurface = Color(0xFF312E81);
  static const darkPaleLavender = Color(0xFF433878);
  static const darkTextPrimary = Color(0xFFF1F5F9);
  static const darkTextMuted = Color(0xFF94A3B8);
  static const darkBorder = Color(0xFF334155);
  static const darkProgressTrack = Color(0xFF334155);
  static const darkDoneSurface = Color(0xFF252B45);
  static const darkInputSurface = Color(0xFF263349);
  static const darkDanger = Color(0xFFF87171);
  static const darkDangerSoft = Color(0xFF450A0A);
  static const darkWarning = Color(0xFFFBBF24);
  static const darkWarningSoft = Color(0xFF422C0A);
  static const darkSuccess = Color(0xFF4ADE80);
  static const darkSuccessSoft = Color(0xFF143524);
  static const darkFlowSurface = Color(0xFF253655);
  static const darkPriorityMedium = Color(0xFFFFB74D);
  static const darkPriorityLow = Color(0xFF1E3A5F);
  static const darkCompletion = Color(0xFF6EE7B7);
  static const darkProgressBackground = Color(0xFF304568);
  static const darkDangerSurface = Color(0xFF351C24);
  // Task priority badges
  static const darkPriorityHigh = Color(0xFFF87171);
  static const darkOnPriorityHigh = Color(0xFF450A0A);
  static const darkOnPriorityMedium = Color(0xFF422006);
  static const darkOnPriorityLow = Color(0xFFBFDBFE);

  // Completion indicator
  static const darkOnCompletion = Color(0xFF064E3B);
}

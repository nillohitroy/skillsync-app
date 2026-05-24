import 'package:skillsync/sidebar_item.dart';
import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class NavConstants {
  static final List<SidebarItem> studentSidebarItems = [
    SidebarItem(
      title: 'Dashboard',
      icon: Icons.dashboard_outlined,
      route: '/student/dashboard',
    ),
    SidebarItem(
      title: 'Earnings',
      icon: Icons.payments_outlined,
      route: '/student/earnings',
    ),
    SidebarItem(
      title: 'Market',
      icon: Icons.storefront_outlined,
      route: '/student/market',
    ),
    SidebarItem(
      title: 'Workspace',
      icon: Icons.work_outline,
      route: '/student/workspace',
    ),
  ];

  static final List<SidebarItem> smeSidebarItems = [
    SidebarItem(
      title: 'Dashboard',
      icon: Icons.dashboard_outlined,
      route: '/sme/dashboard',
    ),
    SidebarItem(
      title: 'Automations',
      icon: Icons.bolt_outlined,
      route: '/sme/automations',
    ),
    SidebarItem(
      title: 'Jobs',
      icon: Icons.business_center_outlined,
      route: '/sme/jobs',
    ),
    SidebarItem(
      title: 'Pipeline',
      icon: Icons.account_tree_outlined,
      route: '/sme/pipeline',
    ),
  ];
}

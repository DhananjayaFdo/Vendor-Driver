class DashboardStatsEntity {
  final int pendingOrders;
  final int processingOrders;
  final int readyOrders;
  final int todayOrders;
  final int todayEarnings;
  final int activeServices;
  final int totalServices;

  const DashboardStatsEntity({
    this.pendingOrders = 0,
    this.processingOrders = 0,
    this.readyOrders = 0,
    this.todayOrders = 0,
    this.todayEarnings = 0,
    this.activeServices = 0,
    this.totalServices = 0,
  });

  factory DashboardStatsEntity.fromJson(Map<String, dynamic> json) => DashboardStatsEntity(
    pendingOrders: json['pending_orders'] ?? 0,
    processingOrders: json['processing_orders'] ?? 0,
    readyOrders: json['ready_orders'] ?? 0,
    todayOrders: json['today_orders'] ?? 0,
    todayEarnings: json['today_earnings'] ?? 0,
    activeServices: json['active_services'] ?? 0,
    totalServices: json['total_services'] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'pending_orders': pendingOrders,
    'processing_orders': processingOrders,
    'ready_orders': readyOrders,
    'today_orders': todayOrders,
    'today_earnings': todayEarnings,
    'active_services': activeServices,
    'total_services': totalServices,
  };

  DashboardStatsEntity copyWith({
    int? pendingOrders,
    int? processingOrders,
    int? readyOrders,
    int? todayOrders,
    int? todayEarnings,
    int? activeServices,
    int? totalServices,
  }) => DashboardStatsEntity(
    pendingOrders: pendingOrders ?? this.pendingOrders,
    processingOrders: processingOrders ?? this.processingOrders,
    readyOrders: readyOrders ?? this.readyOrders,
    todayOrders: todayOrders ?? this.todayOrders,
    todayEarnings: todayEarnings ?? this.todayEarnings,
    activeServices: activeServices ?? this.activeServices,
    totalServices: totalServices ?? this.totalServices,
  );
}

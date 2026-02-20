/// User roles matching the Spring Boot backend.
enum UserRole {
  admin('ADMIN'),
  manager('MANAGER'),
  owner('OWNER'),
  tenant('TENANT');

  const UserRole(this.value);
  final String value;

  static UserRole fromString(String value) =>
      UserRole.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => UserRole.tenant,
      );
}

/// Inventory item condition.
enum InventoryState {
  good('GOOD'),
  fair('FAIR'),
  needsRepair('NEEDS_REPAIR'),
  replaced('REPLACED');

  const InventoryState(this.value);
  final String value;

  static InventoryState fromString(String value) =>
      InventoryState.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => InventoryState.good,
      );
}

/// Service request lifecycle.
enum ServiceStatus {
  pending('PENDING'),
  inProgress('IN_PROGRESS'),
  completed('COMPLETED'),
  cancelled('CANCELLED');

  const ServiceStatus(this.value);
  final String value;

  static ServiceStatus fromString(String value) =>
      ServiceStatus.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => ServiceStatus.pending,
      );
}

/// Service / invoice type.
enum ServiceType {
  repair('REPAIR'),
  plumbing('PLUMBING'),
  electrical('ELECTRICAL'),
  cleaning('CLEANING'),
  general('GENERAL');

  const ServiceType(this.value);
  final String value;

  static ServiceType fromString(String value) =>
      ServiceType.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => ServiceType.general,
      );
}

/// Maintenance frequency.
enum MaintenanceFrequency {
  weekly('WEEKLY'),
  monthly('MONTHLY'),
  quarterly('QUARTERLY'),
  semiAnnual('SEMI_ANNUAL'),
  annual('ANNUAL');

  const MaintenanceFrequency(this.value);
  final String value;

  static MaintenanceFrequency fromString(String value) =>
      MaintenanceFrequency.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => MaintenanceFrequency.monthly,
      );
}

/// Property type.
enum PropertyType {
  house('HOUSE'),
  apartment('APARTMENT'),
  condo('CONDO'),
  commercial('COMMERCIAL');

  const PropertyType(this.value);
  final String value;

  static PropertyType fromString(String value) =>
      PropertyType.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => PropertyType.house,
      );
}

/// Notification type.
enum NotificationType {
  info('INFO'),
  warning('WARNING'),
  alert('ALERT');

  const NotificationType(this.value);
  final String value;

  static NotificationType fromString(String value) =>
      NotificationType.values.firstWhere(
        (e) => e.value == value.toUpperCase(),
        orElse: () => NotificationType.info,
      );
}

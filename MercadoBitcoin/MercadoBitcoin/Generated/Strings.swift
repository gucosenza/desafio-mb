// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
internal enum MBLocalizable {
  internal enum Detail {
    /// ID: %@
    internal static func id(_ p1: Any) -> String {
      return MBLocalizable.tr("Localizable", "detail.id", String(describing: p1), fallback: "ID: %@")
    }
    /// 
    internal static let title = MBLocalizable.tr("Localizable", "detail.title", fallback: "")
    internal enum Coin {
      /// Moedas
      internal static let title = MBLocalizable.tr("Localizable", "detail.coin.title", fallback: "Moedas")
    }
  }
  internal enum Home {
    /// Exchanges
    internal static let title = MBLocalizable.tr("Localizable", "home.title", fallback: "Exchanges")
    /// Tentar novamente
    internal static let tryAgain = MBLocalizable.tr("Localizable", "home.tryAgain", fallback: "Tentar novamente")
    internal enum Alert {
      /// Erro
      internal static let error = MBLocalizable.tr("Localizable", "home.alert.error", fallback: "Erro")
      /// OK
      internal static let ok = MBLocalizable.tr("Localizable", "home.alert.ok", fallback: "OK")
    }
    internal enum Cell {
      /// Lançado em: %@
      internal static func date(_ p1: Any) -> String {
        return MBLocalizable.tr("Localizable", "home.cell.date", String(describing: p1), fallback: "Lançado em: %@")
      }
      /// Volume: %@
      internal static func volume(_ p1: Any) -> String {
        return MBLocalizable.tr("Localizable", "home.cell.volume", String(describing: p1), fallback: "Volume: %@")
      }
      internal enum Date {
        /// Data de lançamento: N/A
        internal static let empty = MBLocalizable.tr("Localizable", "home.cell.date.empty", fallback: "Data de lançamento: N/A")
      }
      internal enum Volume {
        /// Volume: N/A
        internal static let empty = MBLocalizable.tr("Localizable", "home.cell.volume.empty", fallback: "Volume: N/A")
        /// $0
        internal static let zero = MBLocalizable.tr("Localizable", "home.cell.volume.zero", fallback: "$0")
      }
    }
  }
  internal enum Loading {
    /// Carregando moedas...
    internal static let detail = MBLocalizable.tr("Localizable", "loading.detail", fallback: "Carregando moedas...")
    /// Carregando corretoras...
    internal static let home = MBLocalizable.tr("Localizable", "loading.home", fallback: "Carregando corretoras...")
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension MBLocalizable {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = BundleToken.bundle.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type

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
    internal enum Coin {
      /// Moedas
      internal static let title = MBLocalizable.tr("Localizable", "detail.coin.title", fallback: "Moedas")
      internal enum List {
        /// Nenhuma moeda encontrada
        internal static let empty = MBLocalizable.tr("Localizable", "detail.coin.list.empty", fallback: "Nenhuma moeda encontrada")
      }
    }
    internal enum Description {
      /// Sem descrição disponível
      internal static let empty = MBLocalizable.tr("Localizable", "detail.description.empty", fallback: "Sem descrição disponível")
    }
    internal enum Maker {
      /// Maker Fee: N/A
      internal static let empty = MBLocalizable.tr("Localizable", "detail.maker.empty", fallback: "Maker Fee: N/A")
      /// Maker Fee: %@%%
      internal static func value(_ p1: Any) -> String {
        return MBLocalizable.tr("Localizable", "detail.maker.value", String(describing: p1), fallback: "Maker Fee: %@%%")
      }
    }
    internal enum Taker {
      /// Taker Fee: N/A
      internal static let empty = MBLocalizable.tr("Localizable", "detail.taker.empty", fallback: "Taker Fee: N/A")
      /// Taker Fee: %@%%
      internal static func value(_ p1: Any) -> String {
        return MBLocalizable.tr("Localizable", "detail.taker.value", String(describing: p1), fallback: "Taker Fee: %@%%")
      }
    }
  }
  internal enum Error {
    /// Erro ao carregar moedas
    internal static let coins = MBLocalizable.tr("Localizable", "error.coins", fallback: "Erro ao carregar moedas")
    /// Sem conexão de internet
    internal static let conection = MBLocalizable.tr("Localizable", "error.conection", fallback: "Sem conexão de internet")
    /// Não foi possível carregar os dados
    internal static let generic = MBLocalizable.tr("Localizable", "error.generic", fallback: "Não foi possível carregar os dados")
    /// Tentar novamente
    internal static let tryAgain = MBLocalizable.tr("Localizable", "error.tryAgain", fallback: "Tentar novamente")
  }
  internal enum Home {
    /// Exchanges
    internal static let title = MBLocalizable.tr("Localizable", "home.title", fallback: "Exchanges")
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

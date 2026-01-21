//
//  MenuViewModel.swift
//  CustomSideBarMenu
//
//  Created by OMER DOGAN on 21.01.2026.
//

import Foundation
import SwiftUI
import Combine



class MenuViewModel: ObservableObject {
    @Published var showMenu: Bool = false
    @Published var selectedPage: SideMenuPage = .dashboard

    func closeMenu() {
        withAnimation { showMenu = false }
    }
    func openMenu() {
        withAnimation { showMenu = true }
    }
    func select(page: SideMenuPage) {
        withAnimation {
            selectedPage = page
            showMenu = false
        }
    }
}

enum SideMenuPage: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case analizler = "Analizler"
    case raporlar = "Raporlar"
    case bakim = "Bakım"
    case bildirimler = "Bildirimler"
    case yardim = "Yardım & Destek"
    case ayarlar = "Ayarlar"
    case cikis = "Çıkış Yap"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .dashboard:     return "square.grid.2x2"
        case .analizler:     return "bolt"
        case .raporlar:      return "doc.on.doc"
        case .bakim:         return "wrench.and.screwdriver"
        case .bildirimler:   return "bell"
        case .yardim:        return "headphones"
        case .ayarlar:       return "gearshape"
        case .cikis:         return "arrow.turn.down.left"
        }
    }
    
    // Alt grup için ek
    var isBottomSection: Bool {
        switch self {
        case .yardim, .ayarlar, .cikis: return true
        default: return false
        }
    }
}

struct SideMenuItem: View {
    var title: String
    var icon: String
    var selected: Bool = false
    
    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(selected ? Color.white : Color.white.opacity(0.72))
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(selected ? Color.white : Color.white.opacity(0.72))
        }
        .padding(.vertical, 9)
        .padding(.horizontal, 16)
        .background(
            selected ?
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.white.opacity(0.17), lineWidth: 1.4)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white.opacity(0.07))
                )
            : nil
        )
        .contentShape(Rectangle())
    }
}


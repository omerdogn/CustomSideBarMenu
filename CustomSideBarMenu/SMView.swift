//
//  SMView.swift
//  CustomSideBarMenu
//
//  Created by OMER DOGAN on 21.01.2026.
//

import SwiftUI
import Foundation

struct SMView: View {
    @StateObject var viewModel = MenuViewModel()
    private let menuWidth: CGFloat = 285

    var body: some View {
        ZStack(alignment: .leading) {
            // Sadece menü açıkken gradient
            if viewModel.showMenu {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 160/255, green: 78/255, blue: 35/255),
                        Color(red: 29/255, green: 37/255, blue: 52/255)
                    ]),
                    startPoint: .top, endPoint: .bottom
                )
                .ignoresSafeArea()
            }

            // Menü Paneli
            if viewModel.showMenu {
                SideMenuView(viewModel: viewModel)
                    .frame(width: menuWidth)
                    .transition(.move(edge: .leading))
                    .zIndex(2)
            }

            // Ana içerik (küçülen ekran)
            ZStack(alignment: .topTrailing) {
                mainView
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: viewModel.showMenu ? 32 : 0, style: .continuous))
                    .scaleEffect(viewModel.showMenu ? 0.88 : 1)
                    .offset(x: viewModel.showMenu ? menuWidth - 30 : 0, y: viewModel.showMenu ? 36 : 0)
                    .shadow(color: viewModel.showMenu ? .black.opacity(0.16) : .clear, radius: 28, x: 0, y: 0)
                    .animation(.spring(response: 0.36, dampingFraction: 0.87), value: viewModel.showMenu)
                    .zIndex(3)
                
                // Menü açıkken sağ üstte çarpı
                if viewModel.showMenu {
                    Button(action: {
                        viewModel.closeMenu()
                    }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 48, height: 48)
                            .background(Color.black.opacity(0.21))
                            .clipShape(Circle())
                            .shadow(radius: 4)
                    }
                    .padding(.top, 18)
                    .padding(.trailing, 24)
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.vertical, viewModel.showMenu ? 22 : 0)
            .zIndex(4)

            // Hamburger butonu (sadece menü kapalıyken)
            if !viewModel.showMenu {
                VStack {
                    HStack {
                        Button(action: {
                            viewModel.openMenu()
                        }) {
                            Image(systemName: "line.3.horizontal")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                                .padding(12)
                                .background(Color.black.opacity(0.35))
                                .clipShape(Circle())
                                .shadow(radius: 2)
                        }
                        Spacer()
                    }
                    .padding(.top, 58)
                    .padding(.leading, 22)
                    Spacer()
                }
                .zIndex(5)
                .transition(.opacity)
            }
        }
        .animation(.default, value: viewModel.showMenu)
    }

    @ViewBuilder
    var mainView: some View {
        switch viewModel.selectedPage {
        case .dashboard:    DashboardView()
        case .analizler:    AnalizlerView()
        case .raporlar:     RaporlarView()
        case .bakim:        BakimView()
        case .bildirimler:  BildirimlerView()
        case .yardim:       YardimDestekView()
        case .ayarlar:      AyarlarView()
        case .cikis:        CikisView()
        }
    }
}

#Preview { SMView() }

//
//  SideMenuView.swift
//  CustomSideBarMenu
//
//  Created by OMER DOGAN on 21.01.2026.
//

import Foundation
import Combine
import SwiftUI

struct SideMenuView: View {
    @ObservedObject var viewModel: MenuViewModel
    
    // Renkler ve tasarım parametreleri
    let gradient = LinearGradient(
        gradient: Gradient(colors: [
            Color(red: 160/255, green: 78/255, blue: 35/255),
            Color(red: 29/255, green: 37/255, blue: 52/255)
        ]),
        startPoint: .top, endPoint: .bottom
    )
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            gradient.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 10) {
                // Profil bölümü
                HStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 52, height: 52)
                        .padding(10)
                        .background(Color.white.opacity(0.09))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    VStack(alignment: .leading, spacing: 3) {
                        Text("ÖMER DOĞAN")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                        Text("Admin")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(.white.opacity(0.75))
                    }
                    Spacer()
                }
                .padding(.top, 32)
                .padding(.horizontal, 14)
                .padding(.bottom, 10)
                
                // Ana menü grubu
                VStack(alignment: .leading, spacing: 14) {
                    ForEach(SideMenuPage.allCases.filter { !$0.isBottomSection }) { page in
                        SideMenuItem(
                            title: page.rawValue,
                            icon: page.icon,
                            selected: viewModel.selectedPage == page
                        )
                        
                        .onTapGesture {
                            withAnimation(.spring()) {
                                viewModel.selectedPage = page
                                viewModel.showMenu = false
                            }
                        }
                    }
                }
                .padding(.vertical, 22)
                .padding(.leading, 8)
                
                Spacer()

              
                // Alt grup menü (yardım, ayarlar, çıkış)
                VStack(alignment: .leading, spacing: 14) {
                    // Divider
                    Divider()
                        .background(Color.white.opacity(0.4))
                   
                    
                    ForEach(SideMenuPage.allCases.filter { $0.isBottomSection }) { page in
                        SideMenuItem(
                            title: page.rawValue,
                            icon: page.icon,
                            selected: viewModel.selectedPage == page
                        )
                        .onTapGesture {
                            withAnimation(.spring()) {
                                viewModel.selectedPage = page
                                viewModel.showMenu = false
                            }
                        }
                    }
                }
                .padding(.leading, 8)
                .padding(.bottom, 32)
            }
            .padding(.horizontal, 16)
        }
    }
}
struct DashboardView: View {
    var body: some View {
        
        ZStack {
            Color.white.ignoresSafeArea()
            VStack {
                
                Text("Dashboard")
            }

        }
    }
    
}


struct AnalizlerView: View {
    var body: some View {
        
        ZStack {
            Color.white.ignoresSafeArea()
            VStack {
                
                Text("Analizler")
            }

        }
    }
    
}




struct RaporlarView: View { var body: some View { dummyScreen("Raporlar") } }
struct BakimView: View { var body: some View { dummyScreen("Bakım") } }
struct BildirimlerView: View { var body: some View { dummyScreen("Bildirimler") } }
struct YardimDestekView: View { var body: some View { dummyScreen("Yardım & Destek") } }
struct AyarlarView: View { var body: some View { dummyScreen("Ayarlar") } }
struct CikisView: View { var body: some View { dummyScreen("Çıkış Yap") } }

@ViewBuilder
func dummyScreen(_ name: String) -> some View {
    VStack {
        Spacer()
        Text(name)
            .font(.largeTitle.bold())
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.white)
}

// ----
#Preview { SideMenuView(viewModel: MenuViewModel()) }

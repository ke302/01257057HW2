//
//  ContentView.swift
//  01257057HW2
//
//  Created by user05 on 2025/10/2.
//

import SwiftUI

struct ContentView: View {
    // 狀態：控制頂部 Uber Eats/搭乘 是否顯示
    @State private var showTopBar: Bool = true
    @State private var topBarHeight: CGFloat = 0

    // 以拖曳手勢偵測捲動方向（穩定可用）
    @State private var lastDragTranslationY: CGFloat = 0

    var body: some View {
        VStack(spacing: 0) {
            // 可收合的 Uber Eats / 搭乘 區塊
            TopSegmentWithImage()
                .background(
                    GeometryReader { proxy in
                        Color.clear
                            .onAppear { topBarHeight = proxy.size.height }
                            .onChange(of: proxy.size.height) { _, new in
                                topBarHeight = new
                            }
                    }
                )
                .frame(height: showTopBar ? topBarHeight : 0, alignment: .top)
                .clipped()
                .animation(.easeInOut(duration: 0.22), value: showTopBar)

            // 住家和小鈴噹（與上方之間的間距由這裡控制，避免收合時留白）
            HStack(spacing:0){
                HStack(spacing:5){
                    Text("住家 ")
                        .font(.system(size: 16))
                    Image(systemName: "chevron.down")
                        .resizable()
                        .scaledToFit()
                        .frame(width:10, height:10)
                        .foregroundStyle(Color.black)
                        .font(.system(size: 16,weight: .bold))
                }
                Spacer()
                Image(systemName: "bell")
                    .resizable()
                    .scaledToFit()
                    .frame(width:20, height:20)
            }
            .padding(.leading, 16)
            .padding(.trailing, 30)
            .padding(.top, showTopBar ? 13 : 0) // 模擬原先 VStack(spacing: 13) 的間距

            // 主內容：使用 pinned section header 讓分類列(Typeone)可黏住
            ScrollView {
                LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                    Section {
                        // 以下為示例內容，你可替換成實際頁面內容
                        VStack(spacing: 16) {
                            ForEach(0..<20, id: \.self) { i in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.gray.opacity(0.1))
                                    .frame(height: 80)
                                    .overlay(
                                        Text("內容 \(i + 1)")
                                            .foregroundStyle(Color.black)
                                    )
                                    .padding(.horizontal, 16)
                            }
                        }
                        .padding(.top, 8)

                        // 你原本計畫的區塊
                        // 食物類型
                        // 關鍵字類型
                        // 精選推薦
                        // 您可能喜歡的地點
                    } header: {
                        // 可水平捲動的分類列；作為 Section Header 以便 pinned
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                Typeone(imageone: "全部", nameone: "全部", isSelected: true)
                                // 可在此加入更多 Typeone(...)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                        }
                        .background(Color.white) // 黏住時有實底色，避免透出
                        .zIndex(1) // 確保在內容之上
                    }
                }
            }
            // 同時偵測拖曳方向（不阻擋 ScrollView 捲動）
            .simultaneousGesture(
                DragGesture()
                    .onChanged { value in
                        let dy = value.translation.height - lastDragTranslationY
                        let threshold: CGFloat = 6 // 靈敏度閾值，越小越敏感

                        if dy < -threshold {
                            // 往上拖（內容上移） -> 收合
                            if showTopBar {
                                withAnimation(.easeOut(duration: 0.2)) {
                                    showTopBar = false
                                }
                            }
                        } else if dy > threshold {
                            // 往下拖（內容下移） -> 展開
                            if !showTopBar {
                                withAnimation(.easeOut(duration: 0.2)) {
                                    showTopBar = true
                                }
                            }
                        }

                        lastDragTranslationY = value.translation.height
                    }
                    .onEnded { _ in
                        lastDragTranslationY = 0
                    }
            )
        }
    }
}

#Preview {
    ContentView()
}

//最上面一排
struct TopSegmentWithImage: View {
    var body: some View{
        HStack(spacing: 0){
            //uber eats
            HStack(spacing: 10){
                Image(String("uber_eat"))
                    .resizable()
                    .scaledToFit()
                    .frame(width:45, height:45)
                Text("Uber Eats")
                    .font(.system(size: 22,weight: .semibold))
            }
            .foregroundStyle(Color.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 5)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius:8,style:.continuous))
            .overlay(
                Rectangle()
                    .frame(height: 4)
                    .foregroundStyle(Color.black),
                alignment: .bottom
            )
            //搭乘
            HStack(spacing: 10){
                Image(String("car"))
                    .resizable()
                    .scaledToFit()
                    .frame(width:45, height:45)
                Text("搭乘")
                    .font(.system(size: 22))
            }
            .foregroundStyle(Color.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical,5)
            .clipShape(RoundedRectangle(cornerRadius:8,style:.continuous))
            .overlay(
                Rectangle()
                    .frame(height: 4)
                    .foregroundStyle(Color("淺灰")),
                alignment: .bottom
            )
        }

    }
}

struct Typeone: View {
    var imageone:  String
    var nameone:   String
    var isSelected: Bool

    var body: some View {
        HStack(spacing: 6){
            Image(imageone)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
            Text(nameone)
                .font(.system(size: 16, weight: isSelected ? .semibold : .regular))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        // Fill (background) depends on selection
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(isSelected ? Color.gray.opacity(0.2) : Color.clear)
        )
        // Border stroke
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

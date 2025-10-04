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
    
    // 量測 pinned header（Typeone 區域）的 frame
    @State private var headerFrame: CGRect = .zero

    // 將底部小字合併為單一 AttributedString，以保留不同區段的樣式
    private var footerInfoText: AttributedString {
        var s1 = AttributedString("Uber 由商家支付行銷和推廣費用，這會影響您可以\n看到的個人化推薦。")
        s1.font = .system(size: 16)

        var s2 = AttributedString("瞭解詳情或更改設定")
        s2.font = .system(size: 16)
        s2.underlineStyle = .single

        return s1 + s2
    }
    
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
            .padding(.bottom, 10)
            .padding(.top, showTopBar ? 13 : 0) // 模擬原先 VStack(spacing: 13) 的間距
            
            // 主內容：使用 pinned section header 讓分類列(Typeone)可黏住
            ScrollView {
                LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                    Section {
                        VStack(spacing: 10) {
                            // 食物類型
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 0){
                                    Typetwo(imagetwo: "珍珠奶茶", nametwo: "珍珠奶茶")
                                    Typetwo(imagetwo: "健康飲食", nametwo: "健康飲食")
                                    Typetwo(imagetwo: "台灣美食", nametwo: "台灣美食")
                                    Typetwo(imagetwo: "百貨商場", nametwo: "百貨商場")
                                    Typetwo(imagetwo: "中秋", nametwo: "中秋")
                                    Typetwo(imagetwo: "藥局", nametwo: "藥局")
                                    Typetwo(imagetwo: "街頭美食", nametwo: "街頭美食")
                                    Typetwo(imagetwo: "沁涼飲品", nametwo: "沁涼飲品")
                                    Typetwo(imagetwo: "披薩", nametwo: "披薩")
                                    Typetwo(imagetwo: "中式美食", nametwo: "中式美食")
                                }
                            }
                            .contentMargins(.horizontal, 16)
                            .scrollClipDisabled()
                            // 關鍵字類型
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8){
                                    Typethree(imagethree: "uberone", namethree: "Uber One")
                                    Typethree(imagethree: "自取", namethree: "自取")
                                    Typethree(imagethree: "優惠方案", namethree: "優惠方案")
                                    Typethree(namethree: "不到30分鐘") // 不放圖
                                    Typethree(imagethree: "評分最高", namethree: "評分最高")
                                    Typethree(imagethree: "評分", namethree: "評分", imagePosition: .all) // 圖在後
                                    Typethree(namethree: "價格", imagePosition: .trailing) // 兩邊都有圖
                                    Typethree(namethree: "飲食限制", imagePosition: .trailing)
                                    Typethree(namethree: "排序", imagePosition: .trailing)
                                }
                            }
                            .contentMargins(.horizontal, 16)
                            .scrollClipDisabled()
                            .padding(.bottom, 12)
                            // 精選推薦
                            typefour(titlename: "Uber Eats 精選推薦", startindex: 0)
                            //花樣太多懶得做了
                            typefour(titlename: "您可能會喜歡的地點", startindex: 2)
                            typefour(titlename: "滿足您的口味", startindex: 5)
                            typefour(titlename: "趕時間嗎？", startindex: 8)
                            typefour(titlename: "快速的外送服務", startindex: 3)
                            typefour(titlename: "全國最愛商家", startindex: 7)
                            typefour(titlename: "最近瀏覽", startindex: 9)
                            //所有商店
                        
                            HStack {
                                Text("所有商店")
                                    .font(.system(size: 20, weight: .medium))
                                    .padding(.horizontal,14)
                                    .padding(.vertical,2)
                                Spacer()
                            }
                            .padding(.bottom,4)
                            storetypetwo(storename: "大店一")
                            storetypetwo(storename: "大店二")
                            storetypetwo(storename: "大店三")
                            storetypetwo(storename: "大店四")
                            storetypetwo(storename: "大店五")
                            storetypetwo(storename: "大店六")
                                .padding(.bottom,16)
                                .overlay(
                                    Rectangle()
                                        .frame(height: 1)
                                        .foregroundStyle(Color.gray.opacity(0.2)),
                                    alignment: .bottom
                                )
                            
                            //底下最後的小字
                            HStack {
                                Text(footerInfoText)
                            }
                            .padding(.horizontal,2)
                            .padding(.vertical,4)
                                
                            
                        }
                        
                        
                    }
                    //功能類型
                    header: {
                        // 可水平捲動的分類列；作為 Section Header 以便 pinned
                        ZStack {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 8) {
                                    Typeone(imageone: "全部", nameone: "全部", isSelected: true)
                                    Typeone(imageone: "生鮮雜貨", nameone: "生鮮雜貨", isSelected: false)
                                    Typeone(imageone: "便利商店", nameone: "便利商店", isSelected: false)
                                    Typeone(imageone: "家庭和自己動手做", nameone: "家庭和自己動手做", isSelected: false)
                                    Typeone(imageone: "Uber Health", nameone: "Uber Health", isSelected: false)
                                    Typeone(imageone: "美味佳餚", nameone: "美味佳餚", isSelected: false)
                                    Typeone(imageone: "各式百貨", nameone: "各式百貨", isSelected: false)
                                    Typeone(imageone: "寵物用品", nameone: "寵物用品", isSelected: false)
                                    Typeone(imageone: "母嬰用品", nameone: "母嬰用品", isSelected: false)
                                    Typeone(imageone: "美妝母嬰", nameone: "美妝母嬰", isSelected: false)
                                    Typeone(imageone: "電子產品", nameone: "電子產品", isSelected: false)
                                }
                                .padding(.horizontal, 16)
                                .padding(.bottom, 4)
                            }
                        }
                        .background(Color.white) // 黏住時有實底色，避免透出
                        // 量測 header 的 frame（在 ScrollView 的命名座標系中）
                        .overlay(
                            GeometryReader { proxy in
                                Color.clear
                                    .preference(
                                        key: HeaderFramePreferenceKey.self,
                                        value: proxy.frame(in: .named("scroll"))
                                    )
                            }
                        )
                        .zIndex(1) // 確保在內容之上
                    }
                }
                // 讓內容不被底部浮動列遮住
                .padding(.bottom, 140)
            }
            // 指定一個命名座標系，供 header 量測使用
            .coordinateSpace(name: "scroll")
            // 接收 header frame
            .onPreferenceChange(HeaderFramePreferenceKey.self) { newValue in
                headerFrame = newValue
            }
            // 同時偵測拖曳方向（不阻擋 ScrollView 捲動）
            .simultaneousGesture(
                DragGesture()
                    .onChanged { value in
                        // 若拖曳從 header 內起始，直接忽略（不觸發收合/展開）
                        if headerFrame.contains(value.startLocation) {
                            lastDragTranslationY = value.translation.height
                            return
                        }
                        
                        let dy = value.translation.height - lastDragTranslationY
                        let threshold: CGFloat = 6 // 靈敏度閾值，越小越敏感
                        
                        if dy < -threshold {
                            // 往上拖（內容上移） -> 收合
                            if showTopBar{
                                withAnimation(.easeOut(duration: 0.2)) {
                                    showTopBar = false
                                }
                            }
                        } else if dy > threshold {
                            // 往下拖（內容下移） -> 展開
                            if !showTopBar{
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
        // 底部浮動列
        .overlay(alignment: .bottom) {
            ZStack(alignment: .bottom) {
            
                LinearGradient(
                    gradient: Gradient(stops: [
                        .init(color: Color.white.opacity(0.0), location: 0.0),
                        .init(color: Color.white, location: 0.80) // 30% 高度就變成全白
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea(edges: .bottom)
                .frame(height: 120) // 稍微加高，白色覆蓋更早更大
                .allowsHitTesting(false)            // 不攔截手勢，讓內容可捲動
                BottomBar()
                    .padding(.horizontal, 12)
                    .padding(.bottom, 8)
            }
        }
    }
}

#Preview {
    ContentView()
}

// MARK: - 底部浮動列與相關元件

struct BottomBar: View {
    var body: some View {
        ZStack {
            // 左右兩組圓按鈕
            HStack {
                HStack(spacing: 8) {
                    CircleIconButton(imageName: "首頁", circleSize: 45, iconSize: 20)
                    CircleIconButton(imageName: "地圖", circleSize: 45, iconSize: 20)
                }
                .padding(.horizontal, 4)
                Image("搜尋")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 55, height: 45)
                    .padding(.horizontal, 35)
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(.white)
                            .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
                    )
                    
                    
                HStack(spacing: 8) {
                    CircleIconButton(imageName: "購物", circleSize: 45, iconSize: 20)
                    CircleIconButton(imageName: "個人資訊", circleSize: 45, iconSize: 28)
                }
                .padding(.horizontal, 4)
            }
            .padding(.horizontal, 16)
        }
    }
}

//底下圖標圓圈大小設定
struct CircleIconButton: View {
    let imageName: String
    var circleSize: CGFloat = 56   // 外圈的直徑
    var iconSize: CGFloat = 24     // 圖示大小

    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: iconSize, height: iconSize)                 // 圖示小
            .padding((circleSize - iconSize) / 2)                     // 用 padding 把外圈撐大
            .background(Color.white)
            .clipShape(Circle())                                      // 變成圓
            .overlay(                                                 // 若要外框
                Circle().stroke(Color.black.opacity(0.1), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
    }
}


//uber eats / 搭乘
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
//功能類型
struct Typeone: View {
    var imageone:  String
    var nameone:   String
    var isSelected: Bool

    var body: some View {
        HStack(spacing: 4){
            Image(imageone)
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 25)
            Text(nameone)
                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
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
//食物類型
struct Typetwo: View {
    var imagetwo:  String
    var nametwo:   String
    
    var body:some View{
        VStack(spacing: 4){
            Image(imagetwo)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 50)
            Text(nametwo)
                .font(.system(size: 14, weight: .regular))
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
    }
}
//關鍵詞類型
struct Typethree: View {
    enum ImagePosition {
        case leading
        case trailing
        case all
    }

    var imagethree: String? = nil
    var namethree:  String
    var imagePosition: ImagePosition = .leading
    
    var body: some View {
        HStack(spacing: 4){
            if let imagethree, imagePosition == .leading || imagePosition == .all {
                Image(imagethree)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 25)
            }
            
            Text(namethree)
                .font(.system(size: 15, weight: .regular))
            
            if  imagePosition == .trailing || imagePosition == .all {
                Image(systemName: "chevron.down")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 5, height: 25)
                    .padding(.horizontal, 6)
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 6)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.gray.opacity(0.1))
        )
    }
}
//店家類型
struct typefour: View {
    var titlename:  String
    let stores: [String] = ["店一","店二","店三","店四","店五","店六","店七","店八","店九","店十"]
    var startindex: Int
    var body: some View {
        let ordered = Array(stores[startindex..<stores.count] + stores[0..<startindex])
        VStack(spacing: 0){
            HStack {
                Text(titlename)
                    .font(.system(size: 20, weight: .medium))
                    .padding(.horizontal,8)
                    .padding(.vertical,2)
                Spacer()
                Image("右展開")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .padding(9)
                    .background(
                        Circle()
                            .fill(Color.gray.opacity(0.1))
                    )
                
            }
            .padding(.leading, 8)
            .padding(.trailing, 12)
            .padding(.bottom, 8)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 0){
                    ForEach(ordered, id: \.self){ store in
                        storetype(storename: store)
                    }
                }
                .padding(.leading,10)
            }
        }
        .padding(.bottom,16)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundStyle(Color.gray.opacity(0.2)),
            alignment: .bottom
        )
    }
}
//店家圖的大小
struct storetype: View{
    var storename: String
    
    var body: some View{
        Image(storename)
            .resizable()
            .scaledToFit()
            .frame(width: 250, height: 200)
    }
}
struct storetypetwo: View{
    var storename: String
    
    var body: some View{
        Image(storename)
            .resizable()
            .scaledToFit()
            .frame(width: 400, height: 225)
            .padding(.bottom, 6)
    }
}
// 用來把 header 的 frame 往上傳
private struct HeaderFramePreferenceKey: PreferenceKey {
    static var defaultValue: CGRect = .zero
    static func reduce(value: inout CGRect, nextValue: () -> CGRect) {
        value = nextValue()
    }
}

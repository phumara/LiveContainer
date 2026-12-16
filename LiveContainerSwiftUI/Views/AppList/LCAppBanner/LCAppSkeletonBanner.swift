//
//  LCAppSkeletonBanner.swift
//  LiveContainerSwiftUI
//

import SwiftUI

struct LCAppSkeletonBanner: View {
    let isGrid: Bool

    var body: some View {
        if isGrid {
            gridBody
        } else {
            listBody
        }
    }

    private var gridBody: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 64, height: 64)

            RoundedRectangle(cornerRadius: 4)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 48, height: 10)
        }
        .padding(.top, 8)
        .frame(maxWidth: .infinity)
        .frame(height: LCAppBannerRootView.gridHeight, alignment: .top)
        .contentShape(Rectangle())
    }

    private var listBody: some View {
        HStack {
            RoundedRectangle(cornerRadius: 13)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 56, height: 56)
            
            VStack(alignment: .leading, spacing: 5) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 100, height: 16)
                
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 150, height: 12)
                
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 120, height: 8)
            }
            
            Spacer()
            
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 70, height: 32)
        }
        .padding()
        .frame(height: 88)
        .background(RoundedRectangle(cornerRadius: 16).fill(Color.gray.opacity(0.1)))
    }
    
}

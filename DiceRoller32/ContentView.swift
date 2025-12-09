//
//  ContentView.swift
//  DiceRoller32
//
//  Created by USER922-32 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var nmbD = 1
    @State private var nmbD1 = 1
    @State private var nmbD2 = 1
    
    var body: some View {
        Text("ทอยเต๋า")
            .font(.system(size: 50))
            .frame(height:100)
        HStack{
            VStack{
                Image(systemName: "die.face.\(nmbD)")
                    .font(.system(size: 100))
                
                Button(action:{
                    withAnimation{
                        nmbD = Int.random(in: 1...6)
                    }

                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            .frame(width: 90)
            VStack{
                Image(systemName: "die.face.\(nmbD1)")
                    .font(.system(size: 100))
                
                Button(action:{
                    withAnimation{
                        nmbD1 = Int.random(in: 1...6)
                    }

                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
                
            }
            .frame(width: 90)
            VStack{
                Image(systemName: "die.face.\(nmbD2)")
                    .font(.system(size: 100))
                
                Button(action:{
                    withAnimation{
                        nmbD2 = Int.random(in: 1...6)
                    }

                },label:{
                    Text("Roll")
                })
                .buttonStyle(.bordered)
            }
            .frame(width: 90)
        }
        Text("\(nmbD+nmbD1+nmbD2)")
            .font(.system(size: 70))
        Button(action:{
            nmbD = 1
            nmbD1 = 1
            nmbD2 = 1
        },label:{
            Text("reset")
                .underline()
        })
    }

}

#Preview {
    ContentView()
}

//
//  ContentView.swift
//  Slot Machine
//
//  Created by Arjun Rana on 04/06/26.
//

import SwiftUI

struct ContentView: View {
    let symbols = ["gfx-bell" , "gfx-cherry" , "gfx-coin" , "gfx-grape" , "gfx-seven" , "gfx-strawberry"]
    
    
    @State private var highscore: Int = UserDefaults.standard.integer(forKey: "HighScore")
    @State private var coins : Int = 100
    @State private var betAmmount: Int = 10
    @State private var reels: Array = [0,1,2]
    @State private var showingInfoView: Bool = false
    @State private var isActiveBet10: Bool = true
    @State private var isActiveBet20: Bool = false
    @State private var showingModel: Bool = false
    @State private var animatingSymbol: Bool = false
    //MARK: - Function
    // spin the Reels
    func spinReels() {
//        reels[0] = Int.random(in: 0...symbols.count - 1)
//        reels[1] = Int.random(in: 0...symbols.count - 1)
//        reels[2] =  Int.random(in: 0...symbols.count - 1)
        reels = reels.map({ _ in
            Int.random(in: 0...symbols.count - 1)
        })
    }
    // chaek the Winning
    func checkWinning() {
        if reels[0] == reels[1] && reels[1] == reels[2] && reels[0] == reels[2] {
            // player Wins
            playerWins()
                // new Highsocre
            if coins > highscore {
                newHighScore()
            }

        }else {
            // Player Loses
            playerLoses()
        }
    }
    func playerWins() {
        coins += betAmmount * 10
    }
    
    func newHighScore() {
        highscore = coins
        UserDefaults.standard.set(highscore, forKey: "HighScore")
    }
    func playerLoses() {
        coins -= betAmmount
    }
    func activateBet20() {
        betAmmount = 20
    }
    func activateBet10() {
        betAmmount = 10
    }
    
    // GAMES IS OVER
    func isGameOver() {
        if coins <= 0 {
            showingModel = true
        }
    }
    
    func resetGame() {
        UserDefaults.standard.set(0, forKey: "HighScore")
        highscore = 0
        coins = 100
        activateBet10()
        
    }
    
    var body: some View {
        ZStack{
            //MARK: - BackGround
            LinearGradient(gradient: Gradient(colors: [Color("ColorPink") ,
                                                       Color("ColorPurple")]), startPoint: .top, endPoint: .bottom).edgesIgnoringSafeArea(.all)
            //MARK: - InTerface
            VStack(alignment: .center , spacing: 5) {
                
                
                //MARK: - Header
                LogoView()
                Spacer()
                //MARK: - Score
                HStack{
                    HStack{
                        Text("Your\nCoin".uppercased()).scorelabelStyle().multilineTextAlignment(.trailing)
                        
                        Text("\(coins)").scoreNumberStyle()
                            .modifier(ShadowModifier())
                            .layoutPriority(1)
                    }
                    .modifier(ScoreContainermodifier())
                    Spacer()
                    HStack{
                        Text("\(highscore)").scoreNumberStyle()
                            .modifier(ShadowModifier())
                            .layoutPriority(1)
                        
                        Text("High\nScore".uppercased()).scorelabelStyle().multilineTextAlignment(.leading)
                        
                       
                    }
                    .modifier(ScoreContainermodifier())
                }
                
                
            
                //MARK: - Slot Machine
                
                VStack(alignment: .center){
                    //MARK: - REEL #1
                    ZStack{
                        ReelView()
                        Image(symbols[reels[0]]).resizable().modifier(ImageModifier()).opacity(animatingSymbol ? 1 : 0).offset(y: animatingSymbol ? 0 : -50).animation(.easeOut).onAppear(perform: {
                            self.animatingSymbol.toggle()
                        })
                    }
                    HStack(alignment: .center, spacing: 0){
                        //MARK: - REEL #2
                        ZStack{
                            ReelView()
                            Image(symbols[reels[1]]).resizable().modifier(ImageModifier()).opacity(animatingSymbol ? 1 : 0).offset(y: animatingSymbol ? 0 : -50).animation(.easeOut).onAppear(perform: {
                                self.animatingSymbol.toggle()
                            })
                        }
                        Spacer()
                        //MARK: - REEL #3
                        ZStack{
                            ReelView()
                            Image(symbols[reels[2]]).resizable().modifier(ImageModifier()).opacity(animatingSymbol ? 1 : 0).offset(y: animatingSymbol ? 0 : -50).animation(.easeOut).onAppear(perform: {
                                self.animatingSymbol.toggle()
                            })
                        }
                    }.frame(maxWidth: 500)
                    
                    //MARK: - REEL #4
                    Button(action: {
                        // Spin the reel
                        self.spinReels()
                        // check winning
                        self.checkWinning()
                        // Gmae is Over
                        self.isGameOver()
                    
                        
                    }) {
                        Image("gfx-spin").renderingMode(.original).resizable().modifier(ImageModifier())
                    }
                    
                }//Slot Machine
                .layoutPriority(2)
                //MARK: - Footer
                Spacer()
                HStack(alignment: .center, spacing: 10){
                    HStack {
                        Button(action: {
                            self.activateBet20()
                            isActiveBet20 = true
                            isActiveBet10 = false
                        }){
                            Text("20").foregroundStyle(isActiveBet10 ? .white : .yellow).modifier(BetNumberModifier())
                        }.modifier(BetCapsuleModifier())
                        Image("gfx-casino-chips").resizable().opacity(isActiveBet10 ? 0 : 1).modifier(CasinoChipModifier())
                    }
                    HStack {
                        //MARK: - Bet 10
                        Image("gfx-casino-chips").resizable().opacity(isActiveBet10 ? 1 : 0).modifier(CasinoChipModifier())
                        Button(action: {
                            self.activateBet10()
                            isActiveBet10 = true
                            isActiveBet20  = false
                        }){
                            Text("10").foregroundStyle(isActiveBet10 ? .yellow : .white).modifier(BetNumberModifier())
                        }.modifier(BetCapsuleModifier())
                        
                    }
                }
            }
            //MARK: - Button
            .overlay(
                Button(action: {
                   // print("Reset game")
                    self.resetGame()
                }) {
                    Image(systemName: "arrow.2.circlepath.circle")
                }.modifier(ButtonModifier()), alignment: .topLeading
                
            )
            .overlay(
                //INFO
                Button(action: {
                    print("INFO View")
                    self.showingInfoView = true
                }) {
                    Image(systemName: "info.circle")
                }.modifier(ButtonModifier()), alignment: .topTrailing
            )
            
            .padding()
            .frame(maxWidth: 720)
            .blur(radius: $showingModel.wrappedValue ? 5 : 0 , opaque: false)
            
            
            //MARK: - POPUP
            if $showingModel.wrappedValue {
                ZStack{
                    Color("ColorTransparentBlack").edgesIgnoringSafeArea(.all)
                    //MODAL
                    VStack(spacing: 10) {
                        Text("GAME OVER").font(.system(.title , design: .rounded)).fontWeight(.heavy).padding()
                            .frame(minWidth: 0, maxWidth: .infinity)
                            .background(Color("ColorPink"))
                            .foregroundStyle(.white)
                        Spacer()
                        VStack(alignment: .center, spacing: 16){
                            Image("gfx-seven-reel").resizable().scaledToFit().frame(maxHeight: 72)
                            Text("Bad Luck! You lost all of the coins. \nLet's play again!")
                                .font(.system(.body , design: .rounded))
                                .lineLimit(2)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.gray)
                                .layoutPriority(1)
                            
                            Button {
                                self.showingModel = false
                                self.coins = 100
                            } label: {
                                Text("New Game".uppercased()).font(.system(.body , design: .rounded )).fontWeight(.semibold).accentColor(Color("ColorPink")).padding(.horizontal , 12 ).padding(.vertical , 8).frame(minWidth: 128).background(
                                    Capsule().strokeBorder(lineWidth: 1.75).foregroundStyle(.colorPink)
                                )
                                
                                
                            }

                        }
                        Spacer()
                    }.frame(minWidth: 200 , idealWidth: 200 , maxWidth: 320 , minHeight: 260 ,
                            idealHeight: 280 , maxHeight: 320 , alignment: .center).background(Color(uiColor: .white))
                        .cornerRadius(20)
                        .shadow(color: Color("ColorTransparentBlack"), radius: 6 , x: 0 , y:8)
                }
            }
        }
        .sheet(isPresented: $showingInfoView) {
            InfoView()
        }
    }
    
}
#Preview {
    ContentView()
}


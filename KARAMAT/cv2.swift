import SwiftUI

struct ContentView2: View {
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                Image("Image")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack(spacing: 23) {
                    VStack( spacing: 17) {
                        HStack(spacing:15){ Image("ECHOLET")
                                .resizable() .scaledToFill()
                                .frame(width: 90, height: 77)
                                .clipShape(Circle())
                                .shadow(color: .blue, radius: 10)
                                
                            Text("WELCOME TO ECHOLET🌙")
                               
                                .minimumScaleFactor(0.5)
                                .font(.system(size: 33, weight: .bold, design: .serif))
                            .foregroundColor(.white)}
                        Text("~The ultimate album diary").underline()
                            .font(.system(size: 22, weight: .medium , design: .rounded))
                           
                            .foregroundColor(.white.opacity(0.7))}
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule(style: RoundedCornerStyle.circular)
                            .fill(Color.black.opacity(0.7))
                            .shadow(color: .red, radius: 10)
                    )
                    Text("Click the cover. Catch the vibe!!!").bold()
                        .font(.system(size: 14, weight: .medium , design: .monospaced))
                        .frame(width: 320, height: 45)
                        .background(
                            RoundedRectangle(cornerRadius: 21)
                                .fill(Color.yellow.opacity(0.7))
                                .shadow(color: .red, radius: 10)
                                
                                .foregroundColor(.black.opacity(0.7)))
                    
                    
                    HStack(spacing: 30) {
                        albumLink(
                            image: "brat",
                            album: "BRAT",
                            songs: ["360", "Von dutch", "Club classics", "Apple" , "Mean girls", "Everything is romantic", "365", "Guess ft.Billie eilish"])
                        albumLink(
                            image: "olivia",
                            album: "GUTS",
                            songs: ["vampire", "bad idea right?", "lacy" , "making the bed" , "the grudge", "tenage dream" , "logical" , "get him back!"])
                        albumLink(
                            image: "profile1",
                            album: "AM",
                            songs: ["R U Mine", "Arabella", "I want it all" , "Fireside" , "No.1 Party Anthem", "snap out of it", "I wanna be yours", "Do I wanna know"])
                    }
                    
                    HStack(spacing: 30) {
                        albumLink(
                            image: "tame",
                            album: "Currents",
                            songs: ["Let it happen", "The less I know", "Yes I'm changing", "Nangs", "Eventually", "Gossip", "Reality in motion", "new person/same old mistakes"])
                        
                        albumLink(
                            image: "lana",
                            album: "Did you know thats theres a tunnel under Ocean Blvd",
                            songs: ["Thr Grants", "Sweet", "a&w", "Fingertips", "Margaret" , "Let the light in" , "Kintsugi", "Paris,Texas"])
                        
                        albumLink(
                            image: "cd",
                            album: "Parachutes",
                            songs: ["Shiver", "Sparks", "Yellow" , "Trouble" , "Parachutes" , "High speed" , "we never change", "spies"]
                        )}
                    
                    
                    
                    HStack(spacing: 30) {
                        albumLink(
                            image: "cas",
                            album: "Cry",
                            songs: ["Cry", "Touch", "Hentai" , "Falling in love" , "Pure", "Heavenly" , "Dont let me go" , "Kiss it off me"]
                        )
                        
                        albumLink(
                            image: "tvgirl",
                            album: "French Exit",
                            songs: ["Louise", "Hate yourself", "The getaway" ,"The Blonde" , "Lovers rock" , "Anjela" , "Come when you Call" , "Daughter of a cop"]
                        )
                        
                        albumLink(
                            image: "starboy",
                            album: "Starboy",
                            songs: ["Starboy", "All I know", "Die for you", "Ordinary Life", "Attention", "A lonely night" , "Sidewalks", "Stargirl interlude"]
                        )
                    }
                    HStack(spacing: 30) {
                        albumLink(
                            image: "bm",
                            album: "Doo-Wops and hooligans",
                            songs: ["Grenade", "Our first time", "Runaway baby" , "The lazy song" , "Marry you", "Talking to the moon" , "Count on me" , "Just th way you are"]
                        )
                        
                        albumLink(
                            image: "tame2",
                            album: " The Slow Rush",
                            songs: ["Borderline", "Breathe deeper", "Lost in yesterday", "One more hour" , "Is is true" , "Instant Destiny" , "Glimmer" , "On track"]
                        )
                        
                        albumLink(
                            image: "sza",
                            album: "SOS",
                            songs: ["Kill Bill", "Good days", "Snooze", "Blind" , "Gone girl", "Seek and destroy" , "Smoking on my Ex pack", "Nobody gets me"]
                        )
                    }
                    
                    Spacer()
                }
                .padding()}}}
                                   
    func albumLink(image: String, album: String, songs: [String]) -> some View {
            NavigationLink {
                SongListView(albumName: album, songs: songs)
            } label: {
                CircleImage(name: image)
            }
        }
    }
struct SongListView: View {
    
    let albumName: String
    let songs: [String]
    
    @State private var favourites: Set<String> = []
    
    var body: some View {
        ZStack {
            
            Image("Image")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                Text(albumName)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                List {
                    ForEach(songs, id: \.self) { song in
                        HStack {
                            
                            Text(song)
                                .foregroundColor(.white)
                            Spacer()
                            
                            Button(action: {
                                toggleFavourite(song)
                            }) {
                                Image(systemName: favourites.contains(song)
                                      ? "heart.fill"
                                      : "heart")
                                .foregroundColor(.red)}}
                        .padding(.vertical, 6)
                        .listRowBackground(Color.black.opacity(0.6))}}
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
            .padding()}}
    func toggleFavourite(_ song: String) {
        if favourites.contains(song) {
            favourites.remove(song)
        } else {
            favourites.insert(song)
        }}}
struct CircleImage: View {
    let name: String
    
    var body: some View {
        Image(name)
            .resizable()
            .scaledToFill()
            .frame(width: 100, height: 100)
            .clipShape(Circle())
            .shadow(radius: 5)
    }}
#Preview {
    ContentView2()}


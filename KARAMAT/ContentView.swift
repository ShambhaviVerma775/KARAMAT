import SwiftUI

struct ContentView: View {
    
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var showError: Bool = false
    @State private var isLoggedIn: Bool = false
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image("Image")
                    .resizable() .scaledToFill()
                    .ignoresSafeArea()
                
                VStack (spacing:10){
                    
                    Image("ECHOLET")
                        .resizable() .scaledToFill()
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .shadow(color: .white, radius: 50)
                        .padding(.top, 60)
                        .padding(.horizontal)
                    Text("Where favourites live!!")
                        .font(.system(size: 18, weight: .medium , design: .serif))
                        .frame(width: 230, height: 45)
                        .background(
                            RoundedRectangle(cornerRadius: 21)
                                .fill(Color.purple.opacity(0.7))
                                .shadow(color: .white, radius: 10)
                                
                                .foregroundColor(.black.opacity(0.7)))
                    VStack(spacing: 20) {
                        Text("USER LOGIN")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .bold()
                            .foregroundColor(.blue)
                        
                        HStack {
                            Image(systemName: "person.fill")
                                .foregroundColor(.blue)
                            
                            TextField("Username", text: $username)
                                .padding()
                                .background(Color.white.opacity(0.15))
                                .cornerRadius(12)
                            .foregroundColor(.black)}
                        
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.blue)
                            SecureField("Password", text: $password)
                                .padding()
                                .background(Color.white.opacity(0.15))
                                .cornerRadius(12)
                            .foregroundColor(.black)}
                        
                        Button(action: loginUser) {
                            Text("Login")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.black)
                            .cornerRadius(15)}
                        
                        if showError {
                            Text("Please enter username and password")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                        
                    } .frame(width: 320, height:270,)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(Color.white.opacity(0.6))
                                .shadow(color: .purple, radius: 20)
                        )
                        .padding(.top, 40)
                        .padding(.horizontal)
                    
                    Spacer()
                   
                    Button("Forgot Password?"){}
                       
                    Button("Sign in through gmail"){}
                        .padding(.bottom, 170)
                    
                }
            }
            
            .navigationDestination(isPresented: $isLoggedIn) {
                ContentView2()
            }
        }}
    
    func loginUser() {
        if username.isEmpty || password.isEmpty {
            showError = true
        } else {
            showError = false
            isLoggedIn = true
        }}}

#Preview {
    ContentView()
}


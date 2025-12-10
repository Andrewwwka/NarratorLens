import SwiftUI
import UIKit
import AVFoundation

struct ContentView: View {
    @State private var inputImage: UIImage?
    @State private var analysisResult: String = "Tap 'Analyze New Photo' to begin."
    @State private var image: Image?
    @State private var showingImagePicker = false
    
    private let narrator = Narrator()
    
    var body: some View { // <-- Starting brace for body
        VStack {
            Text("Narrator Lens")
                .font(.largeTitle.bold())
            
            Text(analysisResult)
                .foregroundColor(.secondary)
                .padding(.bottom,20)
            
            image?
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 300)
                .cornerRadius(10)
            
            Spacer()
            
            Button("Analyze New Photo") {
                showingImagePicker = true
            }
            .buttonStyle(.borderedProminent)
            .padding()
        } // <-- Closing brace for VStack
        .padding()
        
        .sheet(isPresented: $showingImagePicker){
            ImagePicker(selectedImage: $inputImage)
        }
        
        .onChange(of: inputImage) { newImage in
            guard let newImage = newImage else {return}
            
            self.image = Image(uiImage: newImage)
            self.analysisResult = "Analyzing image..."
            
            analyzeImage(newImage) { result in
               
                DispatchQueue.main.async {
                     self.analysisResult = result
                     self.narrator.speak(result)
                }
            }
        }
    }
}

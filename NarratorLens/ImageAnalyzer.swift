import Vision
import UIKit


func analyzeImage(_ image: UIImage, completion: @escaping (String) -> Void) {
    
    
    guard let ciImage = CIImage(image: image) else {
        completion("Error processing image data.")
        return
    }

    
    guard let model = try? VNCoreMLModel(for: MobileNetV2().model) else {
        
        completion("Error: Failed to load Core ML model. Check model file.")
        return
    }
    
    let request = VNCoreMLRequest(model: model) { (request, error) in
        
      
        
        // Handle any errors
        if let error = error {
            completion("Vision request failed: \(error.localizedDescription)")
            return
        }
        
        // Process the results
        guard let results = request.results as? [VNClassificationObservation],
              let topResult = results.first else {
            completion("I couldn't identify the scene.")
            return
        }
        
       
        // Clean up the identifier
        let identifier = topResult.identifier.split(separator: ",").first ?? "something"
        let confidence = String(format: "%.1f", topResult.confidence * 100)
        
        let description = "I see a \(identifier). I am \(confidence) percent confident."
        
       
        completion(description)
    }
    
    
    request.imageCropAndScaleOption = .centerCrop

    
    let handler = VNImageRequestHandler(ciImage: ciImage)
    
    
    DispatchQueue.global(qos: .userInitiated).async {
        do {
            try handler.perform([request])
        } catch {
            
            print("Vision request handler failed: \(error.localizedDescription)")
            completion("Vision request failed unexpectedly.")
        }
    }
}

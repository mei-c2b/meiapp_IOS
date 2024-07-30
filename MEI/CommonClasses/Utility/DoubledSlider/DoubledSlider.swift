import UIKit



class CustomSlider: UISlider {
  
  //Set line height value from Interface Builder,i.e. here ten is default value
  @IBInspectable var trackLineHeight: CGFloat = 8
  
  //Set custom size of track so here override trackRect function of slider control
  override func trackRect(forBounds bound: CGRect) -> CGRect {
    return CGRect(origin: bound.origin, size: CGSize(width: bound.width, height: trackLineHeight))
  }
}

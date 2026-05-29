import mset


window = mset.UIWindow("Slider Window")
# slider = window.UISliderFloat("Slider", 0.0, 1.0, on_slider_changed)

# # Set the initial value of the slider
# slider.setValue(0.5)

# # Show the window
# window.show()
add_button = mset.UISliderFloat()
add_button.value = 100
add_button.max = 1000
add_button.min = 1
window.addElement(add_button)
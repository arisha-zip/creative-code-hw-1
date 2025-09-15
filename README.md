# creative-code-hw-1
First HW assignment for Creative Code. 

The components of this code can be broken down into a few categories. 

At the very top, a seed is set to be a global variable, meaning it’s accessible from all parts of the sketch, regardless if it’s under the draw() function. 

After the initial integers and floats are established,  3 triangles with side lengths of varying sizes are positioned to be in different quadrants of the canvas, labelled in lines 22-32. After that, there are randomly colored and scattered ellipses (or technically circles) of 3 different sizes. The circles are set at a low enough opacity where blendMode(ADD) highlights the spaces where the shapes intersect, detailed in lines 35-53. 

In lines 56-64, there are vertical lines set to cover the left half of the canvas, and horizontal lines covering the canvas from top to bottom, the interval between all the lines being 40 pixels. This creates a visible grid structure (also due to the stroke being set as 126), which also helps aid the visualization of the squares that are snapped in to fit. These 6 squares are shown within lines 67-71, where they are also randomly colored. By both dividing and multiplying the integers by the spacing, the squares can snap their shape to the nearest grid line.

The next group is two moving “burst” shapes, including a rectangle and an ellipse. I drew a lot from the code we went over in class on Thursday (Sept. 11). They’re able to grow and shrink based on the speed at which the mouse moves on the canvas (if the mouse moves faster, they grow larger faster). Both are sized with the variable circleSize (set as a float at the top of the code), they move in sync with each other. The speed of the mouse is tracked by calculating the distance between the current and previous x and y coordinates of the mouse. That speed is then converted into a target using the function map(). It’s then constrained to ensure the shapes don’t become abnormally large for the canvas. The function lerp() helps create a continuous, smooth animation between the changing sizes of the shapes. All of this is detailed in lines 76-97. Lines 100-102 provide visual text outputs of the actively changing position of the mouse, and size of the shapes. 

The final portion of the code is about the keyboard interactions that help the piece transform, which I used the Rothko example we analyzed earlier, to help me with. If the key “c” is pressed, a new seed is generated, creating a whole new scatter of triangles, circles, and squares (excluding the “burst” shapes). When the mouse is pressed, the background is changed to a different random color. This is shown in lines 108-117.  

All these factors combined are meant to emulate the organized chaos of Kandinsky’s art, imitating his use of shape and color. 

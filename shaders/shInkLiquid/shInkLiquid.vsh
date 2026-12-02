// The ink flask's bowl (F395): passes the vertex's own position through, so the fragment shader works in the GUI's pixel
// space (draw_ink_flask draws one rectangle over the bowl).
attribute vec3 in_Position;
attribute vec4 in_Colour;
attribute vec2 in_TextureCoord;

varying vec2 v_pos;
varying vec4 v_vColour;

void main()
{
    vec4 object_space_pos = vec4( in_Position.x, in_Position.y, in_Position.z, 1.0);
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;
    v_pos = in_Position.xy;
    v_vColour = in_Colour;
}

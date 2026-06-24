using Godot;

namespace ZCodeProject;

/// <summary>
/// Spins the attached node around the Y (up) axis at a configurable speed
/// in degrees per second, framerate-independent via <see cref="Node._Process"/>.
/// </summary>
public partial class Rotator : MeshInstance3D
{
    /// <summary>Rotation speed in degrees per second around the up axis.</summary>
    [Export] public float DegreesPerSecond = 90.0f;

    public override void _Process(double delta)
    {
        RotateY(Mathf.DegToRad(DegreesPerSecond) * (float)delta);
    }
}

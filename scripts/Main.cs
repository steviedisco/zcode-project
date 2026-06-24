using Godot;

namespace ZCodeProject;

/// <summary>
/// Root scene for experiment 01: a holographic rotating cube.
/// The cube (with <see cref="Rotator"/>) is placed at the origin and the
/// camera sits on +Z looking back at it. Everything is wired in Main.tscn.
/// </summary>
public partial class Main : Node3D
{
    public override void _Ready()
    {
        GD.Print($"[{nameof(Main)}] experiment 01 ready — holographic cube spinning");
    }
}

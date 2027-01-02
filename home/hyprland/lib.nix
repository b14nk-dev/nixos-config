{ lib }:
let
  lua = lib.generators.mkLuaInline;

  # Convenience wrapper for `hl.bind(...)`
  bind =
    {
      key,
      action,
      options ? { },
    }:
    {
      _args = [
        (lua key)
        (lua action)
      ]
      ++ lib.optional (options != { }) options;
    };
in
{
  inherit lua bind;
}

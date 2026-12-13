{_, status} =
  System.cmd("mix", ["build"],
    env: [{"MIX_ENV", "prod"}],
    into: IO.stream(:stdio, :line),
    stderr_to_stdout: true
  )

if status != 0, do: Mix.raise("Production build failed with exit status #{status}")

ExUnit.start()

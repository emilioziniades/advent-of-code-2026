set dotenv-load

test:
    mix test

watch:
    watchexec -e ex,exs --clear --no-process-group -- mix test

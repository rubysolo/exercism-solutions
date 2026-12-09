local HelloWorld = {}

function HelloWorld.hello(name)
  return 'Hello, ' .. (name or 'world') .. '!'
end

return HelloWorld
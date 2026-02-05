#!/usr/bin/env lua
-- build.lua - simple wrapper to run ndk-build per ABI and collect .so outputs
-- Usage: lua build.lua [--abis=arm64-v8a,x86_64] [--out=libs] [--ndk-build=/path/to/ndk-build] [--clean] [--jobs=N]

local args = {...}
local opts = {
  abis = {"arm64-v8a","x86_64"},
  out = "app/src/main/jniLibs",
  ndk_build = os.getenv("NDK_BUILD") or "ndk-build",
  clean = false,
  jobs = nil,
  verbose = false,
}

local function file_exists(path)
  local f = io.open(path, "r")
  if f then f:close() return true end
  return false
end

-- Auto-detect common NDK environment variables (if user didn't pass --ndk-build)
local ndk_env_vars = {"ANDROID_NDK_HOME","ANDROID_NDK_ROOT","ANDROID_NDK","NDK_HOME","ANDROID_SDK_ROOT"}
for _, v in ipairs(ndk_env_vars) do
  local p = os.getenv(v)
  if p and opts.ndk_build == "ndk-build" then
    local candidate = p .. "/ndk-build"
    if file_exists(candidate) then
      opts.ndk_build = candidate
      break
    end
    -- NDK may be installed under sdk/ndk/<version>
    local p2 = io.popen('ls -d "'..p..'/ndk'..'/*/ndk-build" 2>/dev/null || true')
    if p2 then
      local found = p2:read('*a')
      p2:close()
      if found and found:match("%S") then
        local first = found:match("(%S+)")
        if first and file_exists(first) then
          opts.ndk_build = first
          break
        end
      end
    end
  end
end

local function split(s, sep)
  local t = {}
  for token in string.gmatch(s, "[^"..sep.."]+") do table.insert(t, token) end
  return t
end

for _, a in ipairs(args) do
  if a:match("^%-%-abis=") then
    opts.abis = split(a:sub(8), ",")
  elseif a:match("^%-%-out=") then
    opts.out = a:sub(7)
  elseif a:match("^%-%-ndk%-build=") then
    opts.ndk_build = a:sub(13)
  elseif a == "--clean" then
    opts.clean = true
  elseif a:match("^%-%-jobs=") then
    opts.jobs = a:match("^%-%-jobs=(%d+)$")
  elseif a == "--verbose" then
    opts.verbose = true
  elseif a == "--help" or a == "-h" then
    print([[
Usage: lua build.lua [options]

Options:
  --abis=comma,separated    ABIs to build (default: arm64-v8a,x86_64)
  --out=DIR                 Output directory to copy .so files into (default: app/src/main/jniLibs; useful for Android Studio)
  --ndk-build=PATH          Path to ndk-build executable (default: $NDK_BUILD, auto-detected via ANDROID_NDK_HOME/ANDROID_NDK_ROOT/NDK_HOME or ndk-build in PATH)
  --clean                   Run 'ndk-build clean' and remove output directory
  --jobs=N                  Pass -jN to ndk-build
  --verbose                 Print detailed output
  --help, -h                Show this help
]])
    os.exit(0)
  else
    io.stderr:write("Unknown option: "..a.."\n")
    os.exit(1)
  end
end

local function run(cmd)
  if opts.verbose then print('$ '..cmd) end
  local ok = os.execute(cmd)
  if type(ok) == 'number' then return ok == 0 end
  return ok
end

local function ensure_dir(path)
  return run(string.format("mkdir -p %q", path))
end

local function find_so_for_abi(abi)
  local t = {}
  -- common ndk-build output dirs to check
  local candidates = {
    string.format("libs/%s", abi),
    string.format("lib/%s", abi),
    string.format("obj/local/%s", abi),
    string.format("build/libs/%s", abi),
  }
  for _, d in ipairs(candidates) do
    local p = io.popen(string.format("ls %q 2>/dev/null | grep -E '\\.(so)$' || true", d))
    if p then
      for f in p:lines() do
        table.insert(t, d .. '/' .. f)
      end
      p:close()
    end
  end
  -- fallback: search for any .so under project containing ABI in path
  if #t == 0 then
    local p = io.popen(string.format("find . -type f -path '*/%s/*' -name '*.so' 2>/dev/null || true", abi))
    if p then
      for f in p:lines() do table.insert(t, f) end
      p:close()
    end
  end
  return t
end

-- Clean action
if opts.clean then
  print("Running ndk-build clean...")
  local cleancmd = string.format('%s clean', opts.ndk_build)
  if opts.jobs then cleancmd = cleancmd .. ' -j' .. opts.jobs end
  if not run(cleancmd) then
    io.stderr:write("ndk-build clean failed\n")
    os.exit(1)
  end
  print("Removing output dir: "..opts.out)
  run(string.format('rm -rf %q', opts.out))
  print("Clean complete.")
  os.exit(0)
end

-- Ensure ndk-build is available
local whichp = io.popen('command -v '..opts.ndk_build..' 2>/dev/null || true')
local whichres = whichp:read('*a')
whichp:close()
if whichres == '' then
  io.stderr:write("Could not find ndk-build binary ('"..opts.ndk_build.."'). Make sure NDK is installed and in PATH, or pass --ndk-build=/path/to/ndk-build\n")
  os.exit(1)
end

-- Build per ABI
local built_any = false
for _, abi in ipairs(opts.abis) do
  print('\n=== Building ABI: '..abi..' ===')
  local cmd = string.format('%s APP_ABI=%s', opts.ndk_build, abi)
  if opts.jobs then cmd = cmd .. ' -j' .. opts.jobs end
  if not run(cmd) then
    io.stderr:write('Build failed for ABI: '..abi.."\n")
  else
    built_any = true
    -- collect .so files
    local so_files = find_so_for_abi(abi)
    if #so_files == 0 then
      io.stderr:write('No .so files found for ABI '..abi.."\n")
    else
      local outdir = opts.out .. '/' .. abi
      ensure_dir(outdir)
      for _, s in ipairs(so_files) do
        local bn = s:match(".*/(.*)$") or s
        local cp = string.format('cp %q %q', s, outdir..'/'..bn)
        if run(cp) then
          print('Copied: '..bn..' -> '..outdir..'/')
        else
          io.stderr:write('Failed to copy '..s.."\n")
        end
      end
    end
  end
end

if not built_any then
  io.stderr:write('\nNo successful builds completed.\n')
  os.exit(1)
end

print('\nAll done. Shared libraries (if any) copied to: '..opts.out)
os.exit(0)

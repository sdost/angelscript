project "angelscript"
  kind "StaticLib"
  language "C++"
  cppdialect "C++17"
  staticruntime "off"

  targetdir("bin/" .. outputdir .. "/%{prj.name}")
  objdir("bin-int/" .. outputdir .. "/%{prj.name}")

  files
  {
    -- AngelScript core
    "sdk/angelscript/source/as_atomic.cpp",
    "sdk/angelscript/source/as_builder.cpp",
    "sdk/angelscript/source/as_bytecode.cpp",
    "sdk/angelscript/source/as_callfunc.cpp",
    "sdk/angelscript/source/as_compiler.cpp",
    "sdk/angelscript/source/as_configgroup.cpp",
    "sdk/angelscript/source/as_context.cpp",
    "sdk/angelscript/source/as_datatype.cpp",
    "sdk/angelscript/source/as_gc.cpp",
    "sdk/angelscript/source/as_generic.cpp",
    "sdk/angelscript/source/as_globalproperty.cpp",
    "sdk/angelscript/source/as_memory.cpp",
    "sdk/angelscript/source/as_module.cpp",
    "sdk/angelscript/source/as_objecttype.cpp",
    "sdk/angelscript/source/as_outputbuffer.cpp",
    "sdk/angelscript/source/as_parser.cpp",
    "sdk/angelscript/source/as_restore.cpp",
    "sdk/angelscript/source/as_scriptcode.cpp",
    "sdk/angelscript/source/as_scriptengine.cpp",
    "sdk/angelscript/source/as_scriptfunction.cpp",
    "sdk/angelscript/source/as_scriptnode.cpp",
    "sdk/angelscript/source/as_scriptobject.cpp",
    "sdk/angelscript/source/as_string.cpp",
    "sdk/angelscript/source/as_string_util.cpp",
    "sdk/angelscript/source/as_thread.cpp",
    "sdk/angelscript/source/as_tokenizer.cpp",
    "sdk/angelscript/source/as_typeinfo.cpp",
    "sdk/angelscript/source/as_variablescope.cpp",

    -- Add-ons
    "sdk/add_on/scriptbuilder/scriptbuilder.cpp",
    "sdk/add_on/scripthelper/scripthelper.cpp",
    "sdk/add_on/scriptstdstring/scriptstdstring.cpp",
    "sdk/add_on/scriptstdstring/scriptstdstring_utils.cpp",
    "sdk/add_on/scriptarray/scriptarray.cpp",
    "sdk/add_on/scriptmath/scriptmath.cpp",
    "sdk/add_on/scriptdictionary/scriptdictionary.cpp",

    -- Headers
    "sdk/angelscript/include/**.h",
    "sdk/angelscript/source/**.h",
    "sdk/add_on/scriptbuilder/**.h",
    "sdk/add_on/scripthelper/**.h",
    "sdk/add_on/scriptstdstring/**.h",
    "sdk/add_on/scriptarray/**.h",
    "sdk/add_on/scriptmath/**.h",
    "sdk/add_on/scriptdictionary/**.h"
  }

  includedirs
  {
    "sdk/angelscript/include",
    "sdk/add_on"
  }

  -- Disable precompiled headers for this library
  enablepch "Off"

  filter "system:windows"
    systemversion "latest"

    -- Platform-specific files
    files
    {
      "sdk/angelscript/source/as_callfunc_x64_msvc.cpp",
      "sdk/angelscript/source/as_callfunc_x64_msvc_asm.asm"
    }

    -- Remove other platform-specific calling convention implementations
    removefiles
    {
      "sdk/angelscript/source/as_callfunc_arm*.cpp",
      "sdk/angelscript/source/as_callfunc_arm*.S",
      "sdk/angelscript/source/as_callfunc_arm64*.cpp",
      "sdk/angelscript/source/as_callfunc_arm64*.S",
      "sdk/angelscript/source/as_callfunc_mips.cpp",
      "sdk/angelscript/source/as_callfunc_ppc*.cpp",
      "sdk/angelscript/source/as_callfunc_sh4.cpp",
      "sdk/angelscript/source/as_callfunc_xenon.cpp",
      "sdk/angelscript/source/as_callfunc_x86.cpp",
      "sdk/angelscript/source/as_callfunc_x64_gcc.cpp",
      "sdk/angelscript/source/as_callfunc_x64_mingw.cpp",
      "sdk/angelscript/source/as_callfunc_riscv64*.cpp",
      "sdk/angelscript/source/as_callfunc_riscv64*.S",
      "sdk/angelscript/source/as_callfunc_e2k.cpp",
      "sdk/angelscript/source/as_callfunc_e2k.S"
    }

  -- SDE-8: AngelScript VM stays optimized in Debug. Script execution is on
  -- the hot path in any scene with scripts attached; debug-stepping into AS
  -- internals is exceedingly rare compared to the per-frame cost.
  filter "configurations:Debug"
    runtime "Debug"
    symbols "on"
    optimize "speed"
    flags { "NoRuntimeChecks" }

  filter "configurations:Release"
    runtime "Release"
    optimize "speed"
    symbols "off"

  filter "configurations:Dist"
    runtime "Release"
    optimize "speed"
    symbols "off"


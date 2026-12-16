project "imgui"
    kind "StaticLib"
    language "C++"
    cppdialect "C++17"

    targetdir ("bin/" .. outputdir .."/%{prj.name}")
	objdir ("bint/" .. outputdir .."/%{prj.name}")

    files{
        "imconfig.h",
        "imgui.h",
        "imgui.cpp",
        "imgui_draw.cpp",
        "imgui_internal.h",
        "imgui_widgets.cpp",
        "imstb_rectpack.h",
        "imstb_textedit.h",
        "imstb_truetype.h",
        "imgui_demo.cpp",
        "imgui_tables.cpp"
    }

    filter "system:windows"
		systemversion "latest"
        staticruntime "On"
        defines "ENGINE_PLATFORM_WINDOWS"
		
	filter "system:linux"
		pic "On"
		links{
			"dl"
		}
        defines "ENGINE_PLATFORM_LINUX"

    filter "configurations:Debug"
		defines "ENGINE_DEBUG"
		runtime "Debug"
		symbols "On"
	filter "configurations:Release"
		defines "ENGINE_RELEASE"
		runtime "Release"
		optimize "On"
	filter {}

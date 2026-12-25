cmake_minimum_required(VERSION 3.22)

# macOS : binaire universel (Apple Silicon + Intel), macOS 10.13 minimum (avant project())
if(APPLE)
  set(CMAKE_OSX_ARCHITECTURES "arm64;x86_64" CACHE STRING "" FORCE)
  set(CMAKE_OSX_DEPLOYMENT_TARGET "10.13" CACHE STRING "" FORCE)
endif()

project(Backdraft VERSION 1.2.0)

include(FetchContent)
# JUCE 8.0.15 : dossier JUCE/ local, ou -DJUCE_DIR=..., sinon archive zip (pas besoin de git)
if(DEFINED JUCE_DIR AND EXISTS "${JUCE_DIR}/CMakeLists.txt")
  add_subdirectory("${JUCE_DIR}" JUCE)
elseif(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/JUCE/CMakeLists.txt")
  add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/JUCE" JUCE)
else()
  FetchContent_Declare(JUCE
    URL https://github.com/juce-framework/JUCE/archive/refs/tags/8.0.15.zip
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
  FetchContent_MakeAvailable(JUCE)
endif()

juce_add_binary_data(BackdraftAssets SOURCES
  logo/NineHandsLogoWhite.svg
  fonts/Poppins-Light.ttf fonts/Poppins-Regular.ttf fonts/Poppins-Medium.ttf fonts/Poppins-Bold.ttf
  assets/knob_shadow.png assets/knob_crown.png assets/knob_cap.png assets/knob_marker.png assets/knob_highlight.png)

juce_add_plugin(Backdraft
  VERSION ${PROJECT_VERSION}
  COMPANY_NAME "Nine Hands DSP"
  PLUGIN_MANUFACTURER_CODE Wiga
  PLUGIN_CODE WgBd
  FORMATS VST3
  VST3_CATEGORIES Fx Reverb
  IS_SYNTH FALSE
  NEEDS_MIDI_INPUT TRUE
  NEEDS_MIDI_OUTPUT FALSE
  PRODUCT_NAME "Backdraft"
  BUNDLE_ID "com.ninehandsdsp.backdraft"
  COPY_PLUGIN_AFTER_BUILD FALSE)

target_sources(Backdraft PRIVATE PluginProcessor.cpp PluginEditor.cpp)

# verrou de taille de la fenetre du DAW (jamais sous 60 %, jamais au-dela de 150 %)
if(APPLE)
  target_sources(Backdraft PRIVATE WindowMinSize.mm)
  target_link_libraries(Backdraft PRIVATE "-framework Cocoa")
else()
  target_sources(Backdraft PRIVATE WindowMinSize.cpp)
endif()
if(WIN32)
  target_link_libraries(Backdraft PRIVATE comctl32 user32)
endif()

target_compile_definitions(Backdraft PUBLIC
  JUCE_WEB_BROWSER=0
  JUCE_USE_CURL=0
  JUCE_VST3_CAN_REPLACE_VST2=0
  JUCE_DISPLAY_SPLASH_SCREEN=0)

target_link_libraries(Backdraft
  PRIVATE
    BackdraftAssets
    juce::juce_audio_utils
    juce::juce_audio_formats
  PUBLIC
    juce::juce_recommended_config_flags
    juce::juce_recommended_warning_flags)

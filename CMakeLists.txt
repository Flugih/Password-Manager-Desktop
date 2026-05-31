cmake_minimum_required(VERSION 3.16)

project(PasswordManager VERSION 0.1 LANGUAGES CXX)
set(CMAKE_AUTORCC ON)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core)
find_package(Qt6 REQUIRED COMPONENTS Core)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appPasswordManager
    main.cpp
)

qt_add_qml_module(appPasswordManager
    URI PasswordManager
    VERSION 1.0
    QML_FILES
        Main.qml
    RESOURCES
        Resource.qrc
)

target_link_libraries(appPasswordManager
    PRIVATE
        Qt6::Core
        Qt6::Quick
        Qt6::Gui
        featureMain
        coreUI
)

add_library(core
    STATIC
        core/network/http_client.h
        core/network/http_client.cpp
        core/config/config.h
        core/config/config.cpp
)
target_include_directories(core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(core
    PRIVATE
        Qt6::Core
        Qt6::Network
)
target_link_libraries(core PRIVATE Qt6::Core)

qt_add_library(coreUI STATIC)
qt_add_qml_module(coreUI
    URI PasswordManager.CoreUI
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/CoreUI"
    SOURCES
        core/ui/navigation_manager.h
        core/ui/navigation_manager.cpp

        core/ui/ui_state_manager.h
        core/ui/ui_state_manager.cpp
)
target_include_directories(coreUI PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_include_directories(coreUI # for MOC padla takaya
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/core/ui
)

qt_add_qml_module(featureMain
    URI PasswordManager.FeatureMain
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/FeatureMain"
    SOURCES

    QML_FILES
        #features/main/view/PasswordsPage.qml
        features/main/view/AboutPage.qml

        features/main/components/InfoBlock.qml
        features/main/components/Category.qml

        features/main/components/NetworkWarning.qml
        features/main/components/Sidebar.qml
        features/main/components/SidebarTab.qml
)
# target_link_libraries(featureMain
#     PRIVATE
#         Qt6::Core
#         Qt6::Gui
#         Qt6::Quick
#         coreUI
#         featureAuth
#         shared
# )

qt_add_qml_module(featureAuth
    URI PasswordManager.FeatureAuth
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/FeatureAuth"
    QML_FILES
        features/auth/view/LoginPage.qml
        features/auth/view/RegisterPage.qml

        features/auth/components/ConfirmButton.qml

        features/auth/components/animations/BorderPulse.qml
        features/auth/components/animations/Shake.qml

    RESOURCES
        features/auth/view/js/Validate.js

    SOURCES
        features/auth/model/request_data.h
        features/auth/model/response_data.h

        features/auth/service/dto/login_model.h

        features/auth/viewmodel/auth_view_model.h
        features/auth/viewmodel/auth_view_model.cpp

        features/auth/repository/auth_repository.h
        features/auth/repository/auth_repository.cpp

        features/auth/service/remote/login_source.h
        features/auth/service/remote/login_source.cpp
        features/auth/service/remote/base_source.h
        features/auth/service/remote/base_source.cpp

        features/auth/service/dto/register_model.h

        features/auth/service/remote/register_source.h
        features/auth/service/remote/register_source.cpp
)
target_include_directories(featureAuth # for MOC padla takaya
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}
        ${CMAKE_CURRENT_SOURCE_DIR}/features/auth/viewmodel
)
target_link_libraries(featureAuth
    PRIVATE
        Qt6::Core
        Qt6::Gui
        Qt6::Quick
        core
        coreUI
        shared
)

qt_add_qml_module(featurePasswords
    URI PasswordManager.FeaturePasswords
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/FeaturePasswords"
    SOURCES

    QML_FILES
        features/passwords/view/PasswordsPage.qml
        features/passwords/components/SyncWarning.qml
)
# target_link_libraries(featureAuth
#     PRIVATE
#         #Qt6::Core
#         Qt6::Gui
#         Qt6::Quick
#         coreUI
#         shared
# )

qt_add_qml_module(featureProfile
    URI PasswordManager.FeatureProfile
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/FeatureProfile"
    SOURCES

    QML_FILES
        features/profile/view/ProfilePage.qml
)
# target_link_libraries(featureProfile
#     PRIVATE
#         Qt6::Core
#         Qt6::Gui
#         Qt6::Quick
#         shared
# )

qt_add_qml_module(shared
    URI PasswordManager.Shared
    VERSION 1.0
    OUTPUT_DIRECTORY "PasswordManager/Shared"
    SOURCES

    QML_FILES
        shared/components/InputField.qml
        shared/components/TextContextMenu.qml
        shared/components/InfoDisplay.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appPasswordManager PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appPasswordManager
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appPasswordManager
    PRIVATE Qt6::Quick dwmapi
)
target_link_libraries(appPasswordManager PRIVATE Qt6::Core)

include(GNUInstallDirs)
install(TARGETS appPasswordManager
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

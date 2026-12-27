/****************************************************************************
** Generated QML type registration code
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include <QtQml/qqml.h>
#include <QtQml/qqmlmoduleregistration.h>

#if __has_include(<BluetoothPairingAgent.h>)
#  include <BluetoothPairingAgent.h>
#endif
#if __has_include(<CompositorBackend.h>)
#  include <CompositorBackend.h>
#endif
#if __has_include(<FileShelfModel.h>)
#  include <FileShelfModel.h>
#endif
#if __has_include(<SpotifyBridge.h>)
#  include <SpotifyBridge.h>
#endif
#if __has_include(<StyleTokensBackend.h>)
#  include <StyleTokensBackend.h>
#endif
#if __has_include(<SysBackend.h>)
#  include <SysBackend.h>
#endif
#if __has_include(<SystemServices.h>)
#  include <SystemServices.h>
#endif
#if __has_include(<SystemStats.h>)
#  include <SystemStats.h>
#endif
#if __has_include(<UserConfigBackend.h>)
#  include <UserConfigBackend.h>
#endif
#if __has_include(<WifiController.h>)
#  include <WifiController.h>
#endif


#if !defined(QT_STATIC)
#define Q_QMLTYPE_EXPORT Q_DECL_EXPORT
#else
#define Q_QMLTYPE_EXPORT
#endif
Q_QMLTYPE_EXPORT void qml_register_types_IslandBackend()
{
    QT_WARNING_PUSH QT_WARNING_DISABLE_DEPRECATED
    qmlRegisterTypesAndRevisions<BluetoothPairingAgent>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<CompositorBackend>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<FileShelfModel>("IslandBackend", 1);
    qmlRegisterEnum<FileShelfModel::Role>("FileShelfModel::Role");
    QMetaType::fromType<QAbstractItemModel *>().id();
    qmlRegisterEnum<QAbstractItemModel::LayoutChangeHint>("QAbstractItemModel::LayoutChangeHint");
    qmlRegisterEnum<QAbstractItemModel::CheckIndexOption>("QAbstractItemModel::CheckIndexOption");
    QMetaType::fromType<QAbstractListModel *>().id();
    qmlRegisterTypesAndRevisions<SpotifyBridge>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<StyleTokensBackend>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<SysBackend>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<SystemServices>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<SystemStats>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<UserConfigBackend>("IslandBackend", 1);
    qmlRegisterTypesAndRevisions<WifiController>("IslandBackend", 1);
    QT_WARNING_POP
    qmlRegisterModule("IslandBackend", 1, 0);
}

static const QQmlModuleRegistration islandBackendRegistration("IslandBackend", qml_register_types_IslandBackend);

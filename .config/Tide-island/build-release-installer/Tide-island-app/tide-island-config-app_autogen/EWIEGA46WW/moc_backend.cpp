/****************************************************************************
** Meta object code from reading C++ file 'backend.hpp'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.12.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../Tide-island-app/backend.hpp"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'backend.hpp' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.12.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN7BackendE_t {};
} // unnamed namespace

template <> constexpr inline auto Backend::qt_create_metaobjectdata<qt_meta_tag_ZN7BackendE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "Backend",
        "errorStringChanged",
        "",
        "colorSchemeChanged",
        "save",
        "QVariantMap",
        "userConfig",
        "setColorScheme",
        "colorScheme",
        "copyToClipboard",
        "text",
        "shortcutBindings",
        "QVariantList",
        "currentCompositor",
        "compositorDisplayName",
        "supportsTideWorkspaceOverview",
        "supportsHyprlandShortcutSnippets",
        "supportsNiriShortcutSnippets",
        "nightLightBackendName",
        "niriConfigCommands",
        "niriShortcutBindingsNeedApply",
        "ensureNiriShortcutBindings",
        "applyShortcutBindings",
        "applicationLauncherFavoritesPath",
        "applicationLauncherFavoriteEntries",
        "saveApplicationLauncherFavorites",
        "favoriteIds",
        "toggleApplicationLauncher",
        "lockScreenSettings",
        "lockScreen",
        "hasPowerProfilesCtl",
        "hasTlp",
        "detectedPowerProfileDriver",
        "userConfigPath",
        "errorString"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'errorStringChanged'
        QtMocHelpers::SignalData<void()>(1, 2, QMC::AccessPublic, QMetaType::Void),
        // Signal 'colorSchemeChanged'
        QtMocHelpers::SignalData<void()>(3, 2, QMC::AccessPublic, QMetaType::Void),
        // Method 'save'
        QtMocHelpers::MethodData<bool(const QVariantMap &)>(4, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { 0x80000000 | 5, 6 },
        }}),
        // Method 'setColorScheme'
        QtMocHelpers::MethodData<void(const QString &)>(7, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 8 },
        }}),
        // Method 'copyToClipboard'
        QtMocHelpers::MethodData<bool(const QString &)>(9, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { QMetaType::QString, 10 },
        }}),
        // Method 'shortcutBindings'
        QtMocHelpers::MethodData<QVariantList() const>(11, 2, QMC::AccessPublic, 0x80000000 | 12),
        // Method 'currentCompositor'
        QtMocHelpers::MethodData<QString() const>(13, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'compositorDisplayName'
        QtMocHelpers::MethodData<QString() const>(14, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'supportsTideWorkspaceOverview'
        QtMocHelpers::MethodData<bool() const>(15, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'supportsHyprlandShortcutSnippets'
        QtMocHelpers::MethodData<bool() const>(16, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'supportsNiriShortcutSnippets'
        QtMocHelpers::MethodData<bool() const>(17, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'nightLightBackendName'
        QtMocHelpers::MethodData<QString() const>(18, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'niriConfigCommands'
        QtMocHelpers::MethodData<QString() const>(19, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'niriShortcutBindingsNeedApply'
        QtMocHelpers::MethodData<bool() const>(20, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'ensureNiriShortcutBindings'
        QtMocHelpers::MethodData<bool()>(21, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'applyShortcutBindings'
        QtMocHelpers::MethodData<bool(const QVariantList &)>(22, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { 0x80000000 | 12, 11 },
        }}),
        // Method 'applicationLauncherFavoritesPath'
        QtMocHelpers::MethodData<QString() const>(23, 2, QMC::AccessPublic, QMetaType::QString),
        // Method 'applicationLauncherFavoriteEntries'
        QtMocHelpers::MethodData<QVariantList() const>(24, 2, QMC::AccessPublic, 0x80000000 | 12),
        // Method 'saveApplicationLauncherFavorites'
        QtMocHelpers::MethodData<bool(const QVariantList &)>(25, 2, QMC::AccessPublic, QMetaType::Bool, {{
            { 0x80000000 | 12, 26 },
        }}),
        // Method 'toggleApplicationLauncher'
        QtMocHelpers::MethodData<bool()>(27, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'lockScreenSettings'
        QtMocHelpers::MethodData<QVariantMap() const>(28, 2, QMC::AccessPublic, 0x80000000 | 5),
        // Method 'lockScreen'
        QtMocHelpers::MethodData<bool()>(29, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'hasPowerProfilesCtl'
        QtMocHelpers::MethodData<bool() const>(30, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'hasTlp'
        QtMocHelpers::MethodData<bool() const>(31, 2, QMC::AccessPublic, QMetaType::Bool),
        // Method 'detectedPowerProfileDriver'
        QtMocHelpers::MethodData<QString() const>(32, 2, QMC::AccessPublic, QMetaType::QString),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'userConfigPath'
        QtMocHelpers::PropertyData<QString>(33, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Constant),
        // property 'errorString'
        QtMocHelpers::PropertyData<QString>(34, QMetaType::QString, QMC::DefaultPropertyFlags, 0),
        // property 'userConfig'
        QtMocHelpers::PropertyData<QVariantMap>(6, 0x80000000 | 5, QMC::DefaultPropertyFlags | QMC::EnumOrFlag | QMC::Constant),
        // property 'colorScheme'
        QtMocHelpers::PropertyData<QString>(8, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable | QMC::StdCppSet, 1),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<Backend, qt_meta_tag_ZN7BackendE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject Backend::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN7BackendE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN7BackendE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN7BackendE_t>.metaTypes,
    nullptr
} };

void Backend::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<Backend *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->errorStringChanged(); break;
        case 1: _t->colorSchemeChanged(); break;
        case 2: { bool _r = _t->save((*reinterpret_cast<std::add_pointer_t<QVariantMap>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 3: _t->setColorScheme((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 4: { bool _r = _t->copyToClipboard((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 5: { QVariantList _r = _t->shortcutBindings();
            if (_a[0]) *reinterpret_cast<QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 6: { QString _r = _t->currentCompositor();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 7: { QString _r = _t->compositorDisplayName();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 8: { bool _r = _t->supportsTideWorkspaceOverview();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 9: { bool _r = _t->supportsHyprlandShortcutSnippets();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 10: { bool _r = _t->supportsNiriShortcutSnippets();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 11: { QString _r = _t->nightLightBackendName();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 12: { QString _r = _t->niriConfigCommands();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 13: { bool _r = _t->niriShortcutBindingsNeedApply();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 14: { bool _r = _t->ensureNiriShortcutBindings();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 15: { bool _r = _t->applyShortcutBindings((*reinterpret_cast<std::add_pointer_t<QVariantList>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 16: { QString _r = _t->applicationLauncherFavoritesPath();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        case 17: { QVariantList _r = _t->applicationLauncherFavoriteEntries();
            if (_a[0]) *reinterpret_cast<QVariantList*>(_a[0]) = std::move(_r); }  break;
        case 18: { bool _r = _t->saveApplicationLauncherFavorites((*reinterpret_cast<std::add_pointer_t<QVariantList>>(_a[1])));
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 19: { bool _r = _t->toggleApplicationLauncher();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 20: { QVariantMap _r = _t->lockScreenSettings();
            if (_a[0]) *reinterpret_cast<QVariantMap*>(_a[0]) = std::move(_r); }  break;
        case 21: { bool _r = _t->lockScreen();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 22: { bool _r = _t->hasPowerProfilesCtl();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 23: { bool _r = _t->hasTlp();
            if (_a[0]) *reinterpret_cast<bool*>(_a[0]) = std::move(_r); }  break;
        case 24: { QString _r = _t->detectedPowerProfileDriver();
            if (_a[0]) *reinterpret_cast<QString*>(_a[0]) = std::move(_r); }  break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (Backend::*)()>(_a, &Backend::errorStringChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (Backend::*)()>(_a, &Backend::colorSchemeChanged, 1))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<QString*>(_v) = _t->userConfigPath(); break;
        case 1: *reinterpret_cast<QString*>(_v) = _t->errorString(); break;
        case 2: *reinterpret_cast<QVariantMap*>(_v) = _t->userConfig(); break;
        case 3: *reinterpret_cast<QString*>(_v) = _t->colorScheme(); break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 3: _t->setColorScheme(*reinterpret_cast<QString*>(_v)); break;
        default: break;
        }
    }
}

const QMetaObject *Backend::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *Backend::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN7BackendE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int Backend::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 25)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 25;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 25)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 25;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 4;
    }
    return _id;
}

// SIGNAL 0
void Backend::errorStringChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 0, nullptr);
}

// SIGNAL 1
void Backend::colorSchemeChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 1, nullptr);
}
QT_WARNING_POP

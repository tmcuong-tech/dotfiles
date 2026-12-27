/****************************************************************************
** Meta object code from reading C++ file 'SysBackend.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.12.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../backend/SysBackend.h"
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'SysBackend.h' doesn't include <QObject>."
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
struct qt_meta_tag_ZN10SysBackendE_t {};
} // unnamed namespace

template <> constexpr inline auto SysBackend::qt_create_metaobjectdata<qt_meta_tag_ZN10SysBackendE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "SysBackend",
        "QML.Element",
        "auto",
        "QML.Singleton",
        "true",
        "brightnessChanged",
        "",
        "val",
        "volumeChanged",
        "volPercentage",
        "isMuted",
        "batteryCapacityChanged",
        "capacity",
        "batteryStatusChanged",
        "statusString",
        "batteryChanged",
        "bluetoothChanged",
        "isConnected",
        "lyricsCurrentLyricChanged",
        "lyricsIsSyncedChanged",
        "lyricsBackendStatusChanged",
        "handleVolumeEvent",
        "fetchCurrentVolume",
        "handleVolumeQueryFinished",
        "exitCode",
        "QProcess::ExitStatus",
        "exitStatus",
        "handleDefaultSinkQueryFinished",
        "handleBatteryMonitorEvent",
        "handleBatteryPropertiesChanged",
        "interfaceName",
        "QVariantMap",
        "changedProperties",
        "invalidatedProperties",
        "handleUpowerBatteryChanged",
        "updateBrightness",
        "updateBatterySysfs",
        "updateBatteryUpower",
        "startLyricsBackend",
        "handleLyricsReadyRead",
        "handleLyricsProcessStateChanged",
        "QProcess::ProcessState",
        "state",
        "handleLyricsProcessFinished",
        "handleLyricsProcessError",
        "QProcess::ProcessError",
        "error",
        "handleLyricsStderr",
        "setLyricsClientActive",
        "clientId",
        "active",
        "batteryCapacity",
        "batteryStatus",
        "lyricsCurrentLyric",
        "lyricsIsSynced",
        "lyricsBackendStatus"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'brightnessChanged'
        QtMocHelpers::SignalData<void(double)>(5, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Double, 7 },
        }}),
        // Signal 'volumeChanged'
        QtMocHelpers::SignalData<void(int, bool)>(8, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 9 }, { QMetaType::Bool, 10 },
        }}),
        // Signal 'batteryCapacityChanged'
        QtMocHelpers::SignalData<void(int)>(11, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 },
        }}),
        // Signal 'batteryStatusChanged'
        QtMocHelpers::SignalData<void(const QString &)>(13, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 14 },
        }}),
        // Signal 'batteryChanged'
        QtMocHelpers::SignalData<void(int, const QString &)>(15, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Int, 12 }, { QMetaType::QString, 14 },
        }}),
        // Signal 'bluetoothChanged'
        QtMocHelpers::SignalData<void(bool)>(16, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::Bool, 17 },
        }}),
        // Signal 'lyricsCurrentLyricChanged'
        QtMocHelpers::SignalData<void()>(18, 6, QMC::AccessPublic, QMetaType::Void),
        // Signal 'lyricsIsSyncedChanged'
        QtMocHelpers::SignalData<void()>(19, 6, QMC::AccessPublic, QMetaType::Void),
        // Signal 'lyricsBackendStatusChanged'
        QtMocHelpers::SignalData<void()>(20, 6, QMC::AccessPublic, QMetaType::Void),
        // Slot 'handleVolumeEvent'
        QtMocHelpers::SlotData<void()>(21, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'fetchCurrentVolume'
        QtMocHelpers::SlotData<void()>(22, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'handleVolumeQueryFinished'
        QtMocHelpers::SlotData<void(int, QProcess::ExitStatus)>(23, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { QMetaType::Int, 24 }, { 0x80000000 | 25, 26 },
        }}),
        // Slot 'handleDefaultSinkQueryFinished'
        QtMocHelpers::SlotData<void(int, QProcess::ExitStatus)>(27, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { QMetaType::Int, 24 }, { 0x80000000 | 25, 26 },
        }}),
        // Slot 'handleBatteryMonitorEvent'
        QtMocHelpers::SlotData<void()>(28, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'handleBatteryPropertiesChanged'
        QtMocHelpers::SlotData<void(const QString &, const QVariantMap &, const QStringList &)>(29, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { QMetaType::QString, 30 }, { 0x80000000 | 31, 32 }, { QMetaType::QStringList, 33 },
        }}),
        // Slot 'handleUpowerBatteryChanged'
        QtMocHelpers::SlotData<void()>(34, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'updateBrightness'
        QtMocHelpers::SlotData<void()>(35, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'updateBatterySysfs'
        QtMocHelpers::SlotData<void()>(36, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'updateBatteryUpower'
        QtMocHelpers::SlotData<void()>(37, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'startLyricsBackend'
        QtMocHelpers::SlotData<void()>(38, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'handleLyricsReadyRead'
        QtMocHelpers::SlotData<void()>(39, 6, QMC::AccessPrivate, QMetaType::Void),
        // Slot 'handleLyricsProcessStateChanged'
        QtMocHelpers::SlotData<void(QProcess::ProcessState)>(40, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { 0x80000000 | 41, 42 },
        }}),
        // Slot 'handleLyricsProcessFinished'
        QtMocHelpers::SlotData<void(int, QProcess::ExitStatus)>(43, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { QMetaType::Int, 24 }, { 0x80000000 | 25, 26 },
        }}),
        // Slot 'handleLyricsProcessError'
        QtMocHelpers::SlotData<void(QProcess::ProcessError)>(44, 6, QMC::AccessPrivate, QMetaType::Void, {{
            { 0x80000000 | 45, 46 },
        }}),
        // Slot 'handleLyricsStderr'
        QtMocHelpers::SlotData<void()>(47, 6, QMC::AccessPrivate, QMetaType::Void),
        // Method 'setLyricsClientActive'
        QtMocHelpers::MethodData<void(const QString &, bool)>(48, 6, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 49 }, { QMetaType::Bool, 50 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
        // property 'batteryCapacity'
        QtMocHelpers::PropertyData<int>(51, QMetaType::Int, QMC::DefaultPropertyFlags | QMC::Final, 2),
        // property 'batteryStatus'
        QtMocHelpers::PropertyData<QString>(52, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Final, 3),
        // property 'lyricsCurrentLyric'
        QtMocHelpers::PropertyData<QString>(53, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Final, 6),
        // property 'lyricsIsSynced'
        QtMocHelpers::PropertyData<bool>(54, QMetaType::Bool, QMC::DefaultPropertyFlags | QMC::Final, 7),
        // property 'lyricsBackendStatus'
        QtMocHelpers::PropertyData<QString>(55, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Final, 8),
    };
    QtMocHelpers::UintData qt_enums {
    };
    QtMocHelpers::UintData qt_constructors {};
    QtMocHelpers::ClassInfos qt_classinfo({
            {    1,    2 },
            {    3,    4 },
    });
    return QtMocHelpers::metaObjectData<SysBackend, void>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums, qt_constructors, qt_classinfo);
}
Q_CONSTINIT const QMetaObject SysBackend::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10SysBackendE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10SysBackendE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN10SysBackendE_t>.metaTypes,
    nullptr
} };

void SysBackend::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<SysBackend *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->brightnessChanged((*reinterpret_cast<std::add_pointer_t<double>>(_a[1]))); break;
        case 1: _t->volumeChanged((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        case 2: _t->batteryCapacityChanged((*reinterpret_cast<std::add_pointer_t<int>>(_a[1]))); break;
        case 3: _t->batteryStatusChanged((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1]))); break;
        case 4: _t->batteryChanged((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QString>>(_a[2]))); break;
        case 5: _t->bluetoothChanged((*reinterpret_cast<std::add_pointer_t<bool>>(_a[1]))); break;
        case 6: _t->lyricsCurrentLyricChanged(); break;
        case 7: _t->lyricsIsSyncedChanged(); break;
        case 8: _t->lyricsBackendStatusChanged(); break;
        case 9: _t->handleVolumeEvent(); break;
        case 10: _t->fetchCurrentVolume(); break;
        case 11: _t->handleVolumeQueryFinished((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QProcess::ExitStatus>>(_a[2]))); break;
        case 12: _t->handleDefaultSinkQueryFinished((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QProcess::ExitStatus>>(_a[2]))); break;
        case 13: _t->handleBatteryMonitorEvent(); break;
        case 14: _t->handleBatteryPropertiesChanged((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QVariantMap>>(_a[2])),(*reinterpret_cast<std::add_pointer_t<QStringList>>(_a[3]))); break;
        case 15: _t->handleUpowerBatteryChanged(); break;
        case 16: _t->updateBrightness(); break;
        case 17: _t->updateBatterySysfs(); break;
        case 18: _t->updateBatteryUpower(); break;
        case 19: _t->startLyricsBackend(); break;
        case 20: _t->handleLyricsReadyRead(); break;
        case 21: _t->handleLyricsProcessStateChanged((*reinterpret_cast<std::add_pointer_t<QProcess::ProcessState>>(_a[1]))); break;
        case 22: _t->handleLyricsProcessFinished((*reinterpret_cast<std::add_pointer_t<int>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<QProcess::ExitStatus>>(_a[2]))); break;
        case 23: _t->handleLyricsProcessError((*reinterpret_cast<std::add_pointer_t<QProcess::ProcessError>>(_a[1]))); break;
        case 24: _t->handleLyricsStderr(); break;
        case 25: _t->setLyricsClientActive((*reinterpret_cast<std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast<std::add_pointer_t<bool>>(_a[2]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(double )>(_a, &SysBackend::brightnessChanged, 0))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(int , bool )>(_a, &SysBackend::volumeChanged, 1))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(int )>(_a, &SysBackend::batteryCapacityChanged, 2))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(const QString & )>(_a, &SysBackend::batteryStatusChanged, 3))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(int , const QString & )>(_a, &SysBackend::batteryChanged, 4))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)(bool )>(_a, &SysBackend::bluetoothChanged, 5))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)()>(_a, &SysBackend::lyricsCurrentLyricChanged, 6))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)()>(_a, &SysBackend::lyricsIsSyncedChanged, 7))
            return;
        if (QtMocHelpers::indexOfMethod<void (SysBackend::*)()>(_a, &SysBackend::lyricsBackendStatusChanged, 8))
            return;
    }
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<int*>(_v) = _t->batteryCapacity(); break;
        case 1: *reinterpret_cast<QString*>(_v) = _t->batteryStatus(); break;
        case 2: *reinterpret_cast<QString*>(_v) = _t->lyricsCurrentLyric(); break;
        case 3: *reinterpret_cast<bool*>(_v) = _t->lyricsIsSynced(); break;
        case 4: *reinterpret_cast<QString*>(_v) = _t->lyricsBackendStatus(); break;
        default: break;
        }
    }
}

const QMetaObject *SysBackend::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *SysBackend::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN10SysBackendE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int SysBackend::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 26)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 26;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 26)
            *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType();
        _id -= 26;
    }
    if (_c == QMetaObject::ReadProperty || _c == QMetaObject::WriteProperty
            || _c == QMetaObject::ResetProperty || _c == QMetaObject::BindableProperty
            || _c == QMetaObject::RegisterPropertyMetaType) {
        qt_static_metacall(this, _c, _id, _a);
        _id -= 5;
    }
    return _id;
}

// SIGNAL 0
void SysBackend::brightnessChanged(double _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 0, nullptr, _t1);
}

// SIGNAL 1
void SysBackend::volumeChanged(int _t1, bool _t2)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 1, nullptr, _t1, _t2);
}

// SIGNAL 2
void SysBackend::batteryCapacityChanged(int _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 2, nullptr, _t1);
}

// SIGNAL 3
void SysBackend::batteryStatusChanged(const QString & _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 3, nullptr, _t1);
}

// SIGNAL 4
void SysBackend::batteryChanged(int _t1, const QString & _t2)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 4, nullptr, _t1, _t2);
}

// SIGNAL 5
void SysBackend::bluetoothChanged(bool _t1)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 5, nullptr, _t1);
}

// SIGNAL 6
void SysBackend::lyricsCurrentLyricChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 6, nullptr);
}

// SIGNAL 7
void SysBackend::lyricsIsSyncedChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 7, nullptr);
}

// SIGNAL 8
void SysBackend::lyricsBackendStatusChanged()
{
    QMetaObject::activate(this, &staticMetaObject, 8, nullptr);
}
QT_WARNING_POP
